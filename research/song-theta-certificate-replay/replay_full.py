from hashlib import sha256
from pathlib import Path
import json
import re
import subprocess
import tempfile
from time import monotonic
from zipfile import ZipFile

root = Path(__file__).resolve().parent
output = root / "full-replay"
output.mkdir(exist_ok=True)
case_ids = ("b0", "b1a", "b1b", "b2a", "b2b", "b3a", "b3b")
stem = "theta_2_8_8_rot1_sb_"
checksums = {
    name: digest
    for digest, name in re.findall(
        r"^([a-f0-9]{64})  (theta_2_8_8_rot1_sb_\w+\.(?:cnf|lrat))$",
        (root / "song-download-guide.txt").read_text(),
        re.M,
    )
}
checker = root / "song-light/work/lratcheck/bin/Release/net9.0/lratcheck.dll"
dotnet = root / "dotnet-sdk/dotnet"


def extract_checked(archive, member, destination, expected_digest):
    digest = sha256()
    with archive.open(member) as source, destination.open("wb") as target:
        while chunk := source.read(1 << 20):
            digest.update(chunk)
            target.write(chunk)
    if digest.hexdigest() != expected_digest:
        raise ValueError(f"SHA-256 mismatch for {member.filename}")


def main():
    start = monotonic()
    try:
        with ZipFile(root / "song-full.zip") as archive:
            indexed = {}
            for member in archive.infolist():
                name = Path(member.filename).name
                if name in checksums:
                    if name in indexed:
                        raise ValueError(f"duplicate file name in archive: {name}")
                    indexed[name] = member
            for case_id in case_ids:
                case = stem + case_id
                formula = case + ".cnf"
                proof = case + ".lrat"
                receipt = output / f"{case_id}.json"
                log = output / f"{case_id}.log"
                expected = {"cnf": checksums[formula], "lrat": checksums[proof]}
                if receipt.exists():
                    prior = json.loads(receipt.read_text())
                    if prior.get("sha256") != expected or prior.get("verdict") != "VERIFIED":
                        raise RuntimeError(f"inconsistent earlier result for {case}")
                    print(f"{case_id}: verified receipt recovered", flush=True)
                    continue
                case_start = monotonic()
                with tempfile.TemporaryDirectory(prefix=f"{case_id}-", dir=output) as name:
                    directory = Path(name)
                    extract_checked(archive, indexed[formula], directory / formula, expected["cnf"])
                    extract_checked(archive, indexed[proof], directory / proof, expected["lrat"])
                    print(f"{case_id}: both file digests match, running the published checker", flush=True)
                    with log.open("w") as stream:
                        result = subprocess.run(
                            [dotnet, checker, directory / formula, directory / proof],
                            stdout=stream,
                            stderr=subprocess.STDOUT,
                        )
                text = log.read_text()
                if result.returncode != 0 or not re.search(r"^VERIFIED\b", text, re.M):
                    raise RuntimeError(f"{case_id}: checker did not verify, see {log}")
                result_data = {
                    "case": case_id,
                    "sha256": expected,
                    "verdict": "VERIFIED",
                    "seconds": round(monotonic() - case_start, 3),
                    "output": text.strip().splitlines(),
                }
                temp = receipt.with_suffix(".tmp")
                temp.write_text(json.dumps(result_data, indent=2) + "\n")
                temp.replace(receipt)
                print(f"{case_id}: VERIFIED in {result_data['seconds']} seconds", flush=True)
        print("stopping reason: all seven published cases verified", flush=True)
    finally:
        print(f"elapsed {monotonic() - start:.3f} seconds", flush=True)


if __name__ == "__main__":
    main()
