import Std.Sat.CNF.Sat

open Std.Sat

namespace SongBranchZero

def rows : Array (List (Nat × Bool)) := #[
  -- DIMACS clause 1867612
  [(2366, true)],
  -- DIMACS clause 1848736
  [(554875, false), (2366, false)],
  -- DIMACS clause 25314
  [(5182, false), (2366, false)],
  -- DIMACS clause 1867611
  [(1826, true)],
  -- DIMACS clause 1848666
  [(554859, false), (1826, false), (2366, false)],
  -- DIMACS clause 1848739
  [(554879, false), (554859, true)],
  -- DIMACS clause 1848747
  [(554881, false), (554879, true)],
  -- DIMACS clause 1848754
  [(554883, false), (554881, true)],
  -- DIMACS clause 1848761
  [(554885, false), (554883, true)],
  -- DIMACS clause 1848768
  [(554887, false), (554885, true)],
  -- DIMACS clause 1848775
  [(554889, false), (554887, true)],
  -- DIMACS clause 1848782
  [(554891, false), (554889, true)],
  -- DIMACS clause 1848792
  [(554893, false), (554891, true)],
  -- DIMACS clause 1848803
  [(554896, false), (554893, true)],
  -- DIMACS clause 1848814
  [(554899, false), (554896, true)],
  -- DIMACS clause 1848825
  [(554902, false), (554899, true)],
  -- DIMACS clause 1848836
  [(554905, false), (554902, true)],
  -- DIMACS clause 1848847
  [(554908, false), (554905, true)],
  -- DIMACS clause 1848858
  [(554911, false), (554908, true)],
  -- DIMACS clause 1848866
  [(554914, false), (554911, true)],
  -- DIMACS clause 1848873
  [(554916, false), (554914, true)],
  -- DIMACS clause 1848880
  [(554918, false), (554916, true)],
  -- DIMACS clause 1848887
  [(554920, false), (554918, true)],
  -- DIMACS clause 1848894
  [(554922, false), (554920, true)],
  -- DIMACS clause 1848901
  [(554924, false), (554922, true)],
  -- DIMACS clause 1848908
  [(554926, false), (554924, true)],
  -- DIMACS clause 1848918
  [(554928, false), (554926, true)],
  -- DIMACS clause 1848929
  [(554931, false), (554928, true)],
  -- DIMACS clause 1848940
  [(554934, false), (554931, true)],
  -- DIMACS clause 1848951
  [(554937, false), (554934, true)],
  -- DIMACS clause 1848962
  [(554940, false), (554937, true)],
  -- DIMACS clause 1848973
  [(554943, false), (554940, true)],
  -- DIMACS clause 1848984
  [(554946, false), (554943, true)],
  -- DIMACS clause 1848995
  [(554949, false), (554946, true)],
  -- DIMACS clause 1849006
  [(554952, false), (554949, true)],
  -- DIMACS clause 1849017
  [(554955, false), (554952, true)],
  -- DIMACS clause 1849028
  [(554958, false), (554955, true)],
  -- DIMACS clause 1849039
  [(554961, false), (554958, true)],
  -- DIMACS clause 1849050
  [(554964, false), (554961, true)],
  -- DIMACS clause 1849061
  [(554967, false), (554964, true)],
  -- DIMACS clause 1849072
  [(554970, false), (554967, true)],
  -- DIMACS clause 1849083
  [(554973, false), (554970, true)],
  -- DIMACS clause 1849094
  [(554976, false), (554973, true)],
  -- DIMACS clause 1849105
  [(554979, false), (554976, true)],
  -- DIMACS clause 1849113
  [(554982, false), (554979, true)],
  -- DIMACS clause 1849123
  [(554984, false), (554982, true)],
  -- DIMACS clause 1849134
  [(554987, false), (554984, true)],
  -- DIMACS clause 1849145
  [(554990, false), (554987, true)],
  -- DIMACS clause 1849156
  [(554993, false), (554990, true)],
  -- DIMACS clause 1849167
  [(554996, false), (554993, true)],
  -- DIMACS clause 1849178
  [(554999, false), (554996, true)],
  -- DIMACS clause 1849189
  [(555002, false), (554999, true)],
  -- DIMACS clause 1849200
  [(555005, false), (555002, true)],
  -- DIMACS clause 1849211
  [(555008, false), (555005, true)],
  -- DIMACS clause 1849222
  [(555011, false), (555008, true)],
  -- DIMACS clause 1849230
  [(555014, false), (555011, true)],
  -- DIMACS clause 1849237
  [(555016, false), (555014, true)],
  -- DIMACS clause 1849247
  [(555018, false), (555016, true)],
  -- DIMACS clause 1849258
  [(555021, false), (555018, true)],
  -- DIMACS clause 1849269
  [(555024, false), (555021, true)],
  -- DIMACS clause 1849280
  [(555027, false), (555024, true)],
  -- DIMACS clause 1849291
  [(555030, false), (555027, true)],
  -- DIMACS clause 1849302
  [(555033, false), (555030, true)],
  -- DIMACS clause 1849313
  [(555036, false), (555033, true)],
  -- DIMACS clause 1849324
  [(555039, false), (555036, true)],
  -- DIMACS clause 1849332
  [(555042, false), (555039, true)],
  -- DIMACS clause 1849339
  [(555044, false), (555042, true)],
  -- DIMACS clause 1849346
  [(555046, false), (555044, true)],
  -- DIMACS clause 1849356
  [(555048, false), (555046, true)],
  -- DIMACS clause 1849367
  [(555051, false), (555048, true)],
  -- DIMACS clause 1849378
  [(555054, false), (555051, true)],
  -- DIMACS clause 1849389
  [(555057, false), (555054, true)],
  -- DIMACS clause 1849400
  [(555060, false), (555057, true)],
  -- DIMACS clause 1849411
  [(555063, false), (555060, true)],
  -- DIMACS clause 1849419
  [(555066, false), (555063, true)],
  -- DIMACS clause 1849426
  [(555068, false), (555066, true)],
  -- DIMACS clause 1849433
  [(555070, false), (555068, true)],
  -- DIMACS clause 1849440
  [(555072, false), (555070, true)],
  -- DIMACS clause 1849450
  [(555074, false), (555072, true)],
  -- DIMACS clause 1849461
  [(555077, false), (555074, true)],
  -- DIMACS clause 1849472
  [(555080, false), (555077, true)],
  -- DIMACS clause 1849483
  [(555083, false), (555080, true)],
  -- DIMACS clause 1849491
  [(555086, false), (555083, true)],
  -- DIMACS clause 1849498
  [(555088, false), (555086, true)],
  -- DIMACS clause 1849505
  [(555090, false), (555088, true)],
  -- DIMACS clause 1849512
  [(555092, false), (555090, true)],
  -- DIMACS clause 1849519
  [(555094, false), (555092, true)],
  -- DIMACS clause 1849529
  [(555096, false), (555094, true)],
  -- DIMACS clause 1849540
  [(555099, false), (555096, true)],
  -- DIMACS clause 1849548
  [(555102, false), (555099, true)],
  -- DIMACS clause 1849555
  [(555104, false), (555102, true)],
  -- DIMACS clause 1849562
  [(555106, false), (555104, true)],
  -- DIMACS clause 1849569
  [(555108, false), (555106, true)],
  -- DIMACS clause 1849576
  [(555110, false), (555108, true)],
  -- DIMACS clause 1849583
  [(555112, false), (555110, true)],
  -- DIMACS clause 1849593
  [(555114, false), (555112, true)],
  -- DIMACS clause 1849601
  [(555117, false), (555114, true)],
  -- DIMACS clause 1849608
  [(555119, false), (555117, true)],
  -- DIMACS clause 1849615
  [(555121, false), (555119, true)],
  -- DIMACS clause 1849622
  [(555123, false), (555121, true)],
  -- DIMACS clause 1849629
  [(555125, false), (555123, true)],
  -- DIMACS clause 1849636
  [(555127, false), (555125, true)],
  -- DIMACS clause 1849643
  [(555129, false), (555127, true)],
  -- DIMACS clause 1849650
  [(555131, false), (555129, true)],
  -- DIMACS clause 1849657
  [(555133, false), (555131, true)],
  -- DIMACS clause 1849664
  [(555135, false), (555133, true)],
  -- DIMACS clause 1849671
  [(555137, false), (555135, true)],
  -- DIMACS clause 1849678
  [(555139, false), (555137, true)],
  -- DIMACS clause 1849685
  [(555141, false), (555139, true)],
  -- DIMACS clause 1849692
  [(555143, false), (555141, true)],
  -- DIMACS clause 1849699
  [(555145, false), (555143, true)],
  -- DIMACS clause 1849706
  [(555147, false), (555145, true)],
  -- DIMACS clause 1849713
  [(555149, false), (555147, true)],
  -- DIMACS clause 1849720
  [(555151, false), (555149, true)],
  -- DIMACS clause 1849727
  [(555153, false), (555151, true)],
  -- DIMACS clause 1849734
  [(555155, false), (555153, true)],
  -- DIMACS clause 1849741
  [(555157, false), (555155, true)],
  -- DIMACS clause 1849748
  [(555159, false), (555157, true)],
  -- DIMACS clause 1849755
  [(555161, false), (555159, true)],
  -- DIMACS clause 1849762
  [(555163, false), (555161, true)],
  -- DIMACS clause 1849769
  [(555165, false), (555163, true)],
  -- DIMACS clause 1849776
  [(555167, false), (555165, true)],
  -- DIMACS clause 1849783
  [(555169, false), (555167, true)],
  -- DIMACS clause 1849790
  [(555171, false), (555169, true)],
  -- DIMACS clause 1849800
  [(555173, false), (555171, true)],
  -- DIMACS clause 1849811
  [(555176, false), (555173, true)],
  -- DIMACS clause 1849822
  [(555179, false), (555176, true)],
  -- DIMACS clause 1849833
  [(555182, false), (555179, true)],
  -- DIMACS clause 1849844
  [(555185, false), (555182, true)],
  -- DIMACS clause 1849855
  [(555188, false), (555185, true)],
  -- DIMACS clause 1849859
  [(555187, false), (555188, true)],
  -- DIMACS clause 1849849
  [(555184, false), (555185, true)],
  -- DIMACS clause 1849838
  [(555181, false), (555182, true)],
  -- DIMACS clause 1849827
  [(555178, false), (555179, true)],
  -- DIMACS clause 1849816
  [(555175, false), (555176, true)],
  -- DIMACS clause 1849805
  [(555172, false), (555173, true)],
  -- DIMACS clause 1849794
  [(555170, false), (555171, true)],
  -- DIMACS clause 1849787
  [(555168, false), (555169, true)],
  -- DIMACS clause 1849780
  [(555166, false), (555167, true)],
  -- DIMACS clause 1849773
  [(555164, false), (555165, true)],
  -- DIMACS clause 1849766
  [(555162, false), (555163, true)],
  -- DIMACS clause 1849759
  [(555160, false), (555161, true)],
  -- DIMACS clause 1849752
  [(555158, false), (555159, true)],
  -- DIMACS clause 1849745
  [(555156, false), (555157, true)],
  -- DIMACS clause 1849738
  [(555154, false), (555155, true)],
  -- DIMACS clause 1849731
  [(555152, false), (555153, true)],
  -- DIMACS clause 1849724
  [(555150, false), (555151, true)],
  -- DIMACS clause 1849717
  [(555148, false), (555149, true)],
  -- DIMACS clause 1849710
  [(555146, false), (555147, true)],
  -- DIMACS clause 1849703
  [(555144, false), (555145, true)],
  -- DIMACS clause 1849696
  [(555142, false), (555143, true)],
  -- DIMACS clause 1849689
  [(555140, false), (555141, true)],
  -- DIMACS clause 1849682
  [(555138, false), (555139, true)],
  -- DIMACS clause 1849675
  [(555136, false), (555137, true)],
  -- DIMACS clause 1849668
  [(555134, false), (555135, true)],
  -- DIMACS clause 1849661
  [(555132, false), (555133, true)],
  -- DIMACS clause 1849654
  [(555130, false), (555131, true)],
  -- DIMACS clause 1849647
  [(555128, false), (555129, true)],
  -- DIMACS clause 1849640
  [(555126, false), (555127, true)],
  -- DIMACS clause 1849633
  [(555124, false), (555125, true)],
  -- DIMACS clause 1849626
  [(555122, false), (555123, true)],
  -- DIMACS clause 1849619
  [(555120, false), (555121, true)],
  -- DIMACS clause 1849612
  [(555118, false), (555119, true)],
  -- DIMACS clause 1849605
  [(555116, false), (555117, true)],
  -- DIMACS clause 1849598
  [(555113, false), (555114, true)],
  -- DIMACS clause 1849587
  [(555111, false), (555112, true)],
  -- DIMACS clause 1849580
  [(555109, false), (555110, true)],
  -- DIMACS clause 1849573
  [(555107, false), (555108, true)],
  -- DIMACS clause 1849566
  [(555105, false), (555106, true)],
  -- DIMACS clause 1849559
  [(555103, false), (555104, true)],
  -- DIMACS clause 1849552
  [(555101, false), (555102, true)],
  -- DIMACS clause 1849545
  [(555098, false), (555099, true)],
  -- DIMACS clause 1849534
  [(555095, false), (555096, true)],
  -- DIMACS clause 1849523
  [(555093, false), (555094, true)],
  -- DIMACS clause 1849516
  [(555091, false), (555092, true)],
  -- DIMACS clause 1849509
  [(555089, false), (555090, true)],
  -- DIMACS clause 1849502
  [(555087, false), (555088, true)],
  -- DIMACS clause 1849495
  [(555085, false), (555086, true)],
  -- DIMACS clause 1849488
  [(555082, false), (555083, true)],
  -- DIMACS clause 1849477
  [(555079, false), (555080, true)],
  -- DIMACS clause 1849466
  [(555076, false), (555077, true)],
  -- DIMACS clause 1849455
  [(555073, false), (555074, true)],
  -- DIMACS clause 1849444
  [(555071, false), (555072, true)],
  -- DIMACS clause 1849437
  [(555069, false), (555070, true)],
  -- DIMACS clause 1849430
  [(555067, false), (555068, true)],
  -- DIMACS clause 1849423
  [(555065, false), (555066, true)],
  -- DIMACS clause 1849416
  [(555062, false), (555063, true)],
  -- DIMACS clause 1849405
  [(555059, false), (555060, true)],
  -- DIMACS clause 1849394
  [(555056, false), (555057, true)],
  -- DIMACS clause 1849383
  [(555053, false), (555054, true)],
  -- DIMACS clause 1849372
  [(555050, false), (555051, true)],
  -- DIMACS clause 1849361
  [(555047, false), (555048, true)],
  -- DIMACS clause 1849350
  [(555045, false), (555046, true)],
  -- DIMACS clause 1849343
  [(555043, false), (555044, true)],
  -- DIMACS clause 1849336
  [(555041, false), (555042, true)],
  -- DIMACS clause 1849329
  [(555038, false), (555039, true)],
  -- DIMACS clause 1849318
  [(555035, false), (555036, true)],
  -- DIMACS clause 1849307
  [(555032, false), (555033, true)],
  -- DIMACS clause 1849296
  [(555029, false), (555030, true)],
  -- DIMACS clause 1849285
  [(555026, false), (555027, true)],
  -- DIMACS clause 1849274
  [(555023, false), (555024, true)],
  -- DIMACS clause 1849263
  [(555020, false), (555021, true)],
  -- DIMACS clause 1849252
  [(555017, false), (555018, true)],
  -- DIMACS clause 1849241
  [(555015, false), (555016, true)],
  -- DIMACS clause 1849234
  [(555013, false), (555014, true)],
  -- DIMACS clause 1849227
  [(555010, false), (555011, true)],
  -- DIMACS clause 1849216
  [(555007, false), (555008, true)],
  -- DIMACS clause 1849205
  [(555004, false), (555005, true)],
  -- DIMACS clause 1849194
  [(555001, false), (555002, true)],
  -- DIMACS clause 1849183
  [(554998, false), (554999, true)],
  -- DIMACS clause 1849172
  [(554995, false), (554996, true)],
  -- DIMACS clause 1849161
  [(554992, false), (554993, true)],
  -- DIMACS clause 1849150
  [(554989, false), (554990, true)],
  -- DIMACS clause 1849139
  [(554986, false), (554987, true)],
  -- DIMACS clause 1849128
  [(554983, false), (554984, true)],
  -- DIMACS clause 1849117
  [(554981, false), (554982, true)],
  -- DIMACS clause 1849110
  [(554978, false), (554979, true)],
  -- DIMACS clause 1849099
  [(554975, false), (554976, true)],
  -- DIMACS clause 1849088
  [(554972, false), (554973, true)],
  -- DIMACS clause 1849077
  [(554969, false), (554970, true)],
  -- DIMACS clause 1849066
  [(554966, false), (554967, true)],
  -- DIMACS clause 1849055
  [(554963, false), (554964, true)],
  -- DIMACS clause 1849044
  [(554960, false), (554961, true)],
  -- DIMACS clause 1849033
  [(554957, false), (554958, true)],
  -- DIMACS clause 1849022
  [(554954, false), (554955, true)],
  -- DIMACS clause 1849011
  [(554951, false), (554952, true)],
  -- DIMACS clause 1849000
  [(554948, false), (554949, true)],
  -- DIMACS clause 1848989
  [(554945, false), (554946, true)],
  -- DIMACS clause 1848978
  [(554942, false), (554943, true)],
  -- DIMACS clause 1848967
  [(554939, false), (554940, true)],
  -- DIMACS clause 1848956
  [(554936, false), (554937, true)],
  -- DIMACS clause 1848945
  [(554933, false), (554934, true)],
  -- DIMACS clause 1848934
  [(554930, false), (554931, true)],
  -- DIMACS clause 1848923
  [(554927, false), (554928, true)],
  -- DIMACS clause 1848912
  [(554925, false), (554926, true)],
  -- DIMACS clause 1848905
  [(554923, false), (554924, true)],
  -- DIMACS clause 1848898
  [(554921, false), (554922, true)],
  -- DIMACS clause 1848891
  [(554919, false), (554920, true)],
  -- DIMACS clause 1848884
  [(554917, false), (554918, true)],
  -- DIMACS clause 1848877
  [(554915, false), (554916, true)],
  -- DIMACS clause 1848870
  [(554913, false), (554914, true)],
  -- DIMACS clause 1848863
  [(554910, false), (554911, true)],
  -- DIMACS clause 1848852
  [(554907, false), (554908, true)],
  -- DIMACS clause 1848841
  [(554904, false), (554905, true)],
  -- DIMACS clause 1848830
  [(554901, false), (554902, true)],
  -- DIMACS clause 1848819
  [(554898, false), (554899, true)],
  -- DIMACS clause 1848808
  [(554895, false), (554896, true)],
  -- DIMACS clause 1848797
  [(554892, false), (554893, true)],
  -- DIMACS clause 1848786
  [(554890, false), (554891, true)],
  -- DIMACS clause 1848779
  [(554888, false), (554889, true)],
  -- DIMACS clause 1848772
  [(554886, false), (554887, true)],
  -- DIMACS clause 1848765
  [(554884, false), (554885, true)],
  -- DIMACS clause 1848758
  [(554882, false), (554883, true)],
  -- DIMACS clause 1848751
  [(554880, false), (554881, true)],
  -- DIMACS clause 1848744
  [(554878, false), (554879, true)],
  -- DIMACS clause 1848677
  [(554861, false), (554859, true)],
  -- DIMACS clause 1848688
  [(554864, false), (554861, true)],
  -- DIMACS clause 1848699
  [(554867, false), (554864, true)],
  -- DIMACS clause 1848710
  [(554870, false), (554867, true)],
  -- DIMACS clause 1848721
  [(554873, false), (554870, true)],
  -- DIMACS clause 1848726
  [(554872, false), (554873, true)],
  -- DIMACS clause 1848715
  [(554869, false), (554870, true)],
  -- DIMACS clause 1848704
  [(554866, false), (554867, true)],
  -- DIMACS clause 1848693
  [(554863, false), (554864, true)],
  -- DIMACS clause 1848682
  [(554860, false), (554861, true)],
  -- DIMACS clause 1849861
  [(5182, true), (554858, true), (554860, true), (554863, true),
    (554866, true), (554869, true), (554872, true), (554875, true),
    (554878, true), (554880, true), (554882, true), (554884, true),
    (554886, true), (554888, true), (554890, true), (554892, true),
    (554895, true), (554898, true), (554901, true), (554904, true),
    (554907, true), (554910, true), (554913, true), (554915, true),
    (554917, true), (554919, true), (554921, true), (554923, true),
    (554925, true), (554927, true), (554930, true), (554933, true),
    (554936, true), (554939, true), (554942, true), (554945, true),
    (554948, true), (554951, true), (554954, true), (554957, true),
    (554960, true), (554963, true), (554966, true), (554969, true),
    (554972, true), (554975, true), (554978, true), (554981, true),
    (554983, true), (554986, true), (554989, true), (554992, true),
    (554995, true), (554998, true), (555001, true), (555004, true),
    (555007, true), (555010, true), (555013, true), (555015, true),
    (555017, true), (555020, true), (555023, true), (555026, true),
    (555029, true), (555032, true), (555035, true), (555038, true),
    (555041, true), (555043, true), (555045, true), (555047, true),
    (555050, true), (555053, true), (555056, true), (555059, true),
    (555062, true), (555065, true), (555067, true), (555069, true),
    (555071, true), (555073, true), (555076, true), (555079, true),
    (555082, true), (555085, true), (555087, true), (555089, true),
    (555091, true), (555093, true), (555095, true), (555098, true),
    (555101, true), (555103, true), (555105, true), (555107, true),
    (555109, true), (555111, true), (555113, true), (555116, true),
    (555118, true), (555120, true), (555122, true), (555124, true),
    (555126, true), (555128, true), (555130, true), (555132, true),
    (555134, true), (555136, true), (555138, true), (555140, true),
    (555142, true), (555144, true), (555146, true), (555148, true),
    (555150, true), (555152, true), (555154, true), (555156, true),
    (555158, true), (555160, true), (555162, true), (555164, true),
    (555166, true), (555168, true), (555170, true), (555172, true),
    (555175, true), (555178, true), (555181, true), (555184, true),
    (555187, true)],
  -- DIMACS clause 1848671
  [(554858, false), (554859, true)]

]

def rowClause : List (Nat × Bool) → CNF.Clause Nat
  | [] => .empty
  | (atom, pol) :: tail => (rowClause tail).add atom pol

def rowEval (assign : Nat → Bool) : List (Nat × Bool) → Bool
  | [] => false
  | (atom, pol) :: tail => (assign atom == pol) || rowEval assign tail

theorem rowClause_eval (assign : Nat → Bool) (row : List (Nat × Bool)) :
    (rowClause row).eval assign = rowEval assign row := by
  induction row with
  | nil => simp [rowClause, rowEval]
  | cons x xs ih =>
    obtain ⟨atom, pol⟩ := x
    simp [rowClause, rowEval, ih]

def core : CNF Nat := ⟨rows.map rowClause⟩

theorem row_true {a : Nat → Bool} (h : CNF.Sat a core) (k : Nat) (hk : k < rows.size) :
    rowEval a rows[k] = true := by
  have h' : core.clauses.all (fun c => c.eval a) = true := h
  have hk' : k < core.clauses.size := by simpa [core] using hk
  have hc := Array.all_eq_true.mp h' k hk'
  simpa [core, rowClause_eval] using hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 10000000 in
theorem core_unsat : core.Unsat := by
  apply CNF.unsat_iff_not_sat.mpr
  intro a sat
  have step0 : a 2366 = true := by
    have h := row_true sat 0 (by decide +kernel)
    change rowEval a [(2366, true)] = true at h
    simp [rowEval] at h
    exact h
  have step1 : a 554875 = false := by
    have h := row_true sat 1 (by decide +kernel)
    change rowEval a [(554875, false), (2366, false)] = true at h
    simp [rowEval, step0] at h
    exact h
  have step2 : a 5182 = false := by
    have h := row_true sat 2 (by decide +kernel)
    change rowEval a [(5182, false), (2366, false)] = true at h
    simp [rowEval, step0] at h
    exact h
  have step3 : a 1826 = true := by
    have h := row_true sat 3 (by decide +kernel)
    change rowEval a [(1826, true)] = true at h
    simp [rowEval] at h
    exact h
  have step4 : a 554859 = false := by
    have h := row_true sat 4 (by decide +kernel)
    change rowEval a [(554859, false), (1826, false), (2366, false)] =
      true at h
    simp [rowEval, step3, step0] at h
    exact h
  have step5 : a 554879 = false := by
    have h := row_true sat 5 (by decide +kernel)
    change rowEval a [(554879, false), (554859, true)] = true at h
    simp [rowEval, step4] at h
    exact h
  have step6 : a 554881 = false := by
    have h := row_true sat 6 (by decide +kernel)
    change rowEval a [(554881, false), (554879, true)] = true at h
    simp [rowEval, step5] at h
    exact h
  have step7 : a 554883 = false := by
    have h := row_true sat 7 (by decide +kernel)
    change rowEval a [(554883, false), (554881, true)] = true at h
    simp [rowEval, step6] at h
    exact h
  have step8 : a 554885 = false := by
    have h := row_true sat 8 (by decide +kernel)
    change rowEval a [(554885, false), (554883, true)] = true at h
    simp [rowEval, step7] at h
    exact h
  have step9 : a 554887 = false := by
    have h := row_true sat 9 (by decide +kernel)
    change rowEval a [(554887, false), (554885, true)] = true at h
    simp [rowEval, step8] at h
    exact h
  have step10 : a 554889 = false := by
    have h := row_true sat 10 (by decide +kernel)
    change rowEval a [(554889, false), (554887, true)] = true at h
    simp [rowEval, step9] at h
    exact h
  have step11 : a 554891 = false := by
    have h := row_true sat 11 (by decide +kernel)
    change rowEval a [(554891, false), (554889, true)] = true at h
    simp [rowEval, step10] at h
    exact h
  have step12 : a 554893 = false := by
    have h := row_true sat 12 (by decide +kernel)
    change rowEval a [(554893, false), (554891, true)] = true at h
    simp [rowEval, step11] at h
    exact h
  have step13 : a 554896 = false := by
    have h := row_true sat 13 (by decide +kernel)
    change rowEval a [(554896, false), (554893, true)] = true at h
    simp [rowEval, step12] at h
    exact h
  have step14 : a 554899 = false := by
    have h := row_true sat 14 (by decide +kernel)
    change rowEval a [(554899, false), (554896, true)] = true at h
    simp [rowEval, step13] at h
    exact h
  have step15 : a 554902 = false := by
    have h := row_true sat 15 (by decide +kernel)
    change rowEval a [(554902, false), (554899, true)] = true at h
    simp [rowEval, step14] at h
    exact h
  have step16 : a 554905 = false := by
    have h := row_true sat 16 (by decide +kernel)
    change rowEval a [(554905, false), (554902, true)] = true at h
    simp [rowEval, step15] at h
    exact h
  have step17 : a 554908 = false := by
    have h := row_true sat 17 (by decide +kernel)
    change rowEval a [(554908, false), (554905, true)] = true at h
    simp [rowEval, step16] at h
    exact h
  have step18 : a 554911 = false := by
    have h := row_true sat 18 (by decide +kernel)
    change rowEval a [(554911, false), (554908, true)] = true at h
    simp [rowEval, step17] at h
    exact h
  have step19 : a 554914 = false := by
    have h := row_true sat 19 (by decide +kernel)
    change rowEval a [(554914, false), (554911, true)] = true at h
    simp [rowEval, step18] at h
    exact h
  have step20 : a 554916 = false := by
    have h := row_true sat 20 (by decide +kernel)
    change rowEval a [(554916, false), (554914, true)] = true at h
    simp [rowEval, step19] at h
    exact h
  have step21 : a 554918 = false := by
    have h := row_true sat 21 (by decide +kernel)
    change rowEval a [(554918, false), (554916, true)] = true at h
    simp [rowEval, step20] at h
    exact h
  have step22 : a 554920 = false := by
    have h := row_true sat 22 (by decide +kernel)
    change rowEval a [(554920, false), (554918, true)] = true at h
    simp [rowEval, step21] at h
    exact h
  have step23 : a 554922 = false := by
    have h := row_true sat 23 (by decide +kernel)
    change rowEval a [(554922, false), (554920, true)] = true at h
    simp [rowEval, step22] at h
    exact h
  have step24 : a 554924 = false := by
    have h := row_true sat 24 (by decide +kernel)
    change rowEval a [(554924, false), (554922, true)] = true at h
    simp [rowEval, step23] at h
    exact h
  have step25 : a 554926 = false := by
    have h := row_true sat 25 (by decide +kernel)
    change rowEval a [(554926, false), (554924, true)] = true at h
    simp [rowEval, step24] at h
    exact h
  have step26 : a 554928 = false := by
    have h := row_true sat 26 (by decide +kernel)
    change rowEval a [(554928, false), (554926, true)] = true at h
    simp [rowEval, step25] at h
    exact h
  have step27 : a 554931 = false := by
    have h := row_true sat 27 (by decide +kernel)
    change rowEval a [(554931, false), (554928, true)] = true at h
    simp [rowEval, step26] at h
    exact h
  have step28 : a 554934 = false := by
    have h := row_true sat 28 (by decide +kernel)
    change rowEval a [(554934, false), (554931, true)] = true at h
    simp [rowEval, step27] at h
    exact h
  have step29 : a 554937 = false := by
    have h := row_true sat 29 (by decide +kernel)
    change rowEval a [(554937, false), (554934, true)] = true at h
    simp [rowEval, step28] at h
    exact h
  have step30 : a 554940 = false := by
    have h := row_true sat 30 (by decide +kernel)
    change rowEval a [(554940, false), (554937, true)] = true at h
    simp [rowEval, step29] at h
    exact h
  have step31 : a 554943 = false := by
    have h := row_true sat 31 (by decide +kernel)
    change rowEval a [(554943, false), (554940, true)] = true at h
    simp [rowEval, step30] at h
    exact h
  have step32 : a 554946 = false := by
    have h := row_true sat 32 (by decide +kernel)
    change rowEval a [(554946, false), (554943, true)] = true at h
    simp [rowEval, step31] at h
    exact h
  have step33 : a 554949 = false := by
    have h := row_true sat 33 (by decide +kernel)
    change rowEval a [(554949, false), (554946, true)] = true at h
    simp [rowEval, step32] at h
    exact h
  have step34 : a 554952 = false := by
    have h := row_true sat 34 (by decide +kernel)
    change rowEval a [(554952, false), (554949, true)] = true at h
    simp [rowEval, step33] at h
    exact h
  have step35 : a 554955 = false := by
    have h := row_true sat 35 (by decide +kernel)
    change rowEval a [(554955, false), (554952, true)] = true at h
    simp [rowEval, step34] at h
    exact h
  have step36 : a 554958 = false := by
    have h := row_true sat 36 (by decide +kernel)
    change rowEval a [(554958, false), (554955, true)] = true at h
    simp [rowEval, step35] at h
    exact h
  have step37 : a 554961 = false := by
    have h := row_true sat 37 (by decide +kernel)
    change rowEval a [(554961, false), (554958, true)] = true at h
    simp [rowEval, step36] at h
    exact h
  have step38 : a 554964 = false := by
    have h := row_true sat 38 (by decide +kernel)
    change rowEval a [(554964, false), (554961, true)] = true at h
    simp [rowEval, step37] at h
    exact h
  have step39 : a 554967 = false := by
    have h := row_true sat 39 (by decide +kernel)
    change rowEval a [(554967, false), (554964, true)] = true at h
    simp [rowEval, step38] at h
    exact h
  have step40 : a 554970 = false := by
    have h := row_true sat 40 (by decide +kernel)
    change rowEval a [(554970, false), (554967, true)] = true at h
    simp [rowEval, step39] at h
    exact h
  have step41 : a 554973 = false := by
    have h := row_true sat 41 (by decide +kernel)
    change rowEval a [(554973, false), (554970, true)] = true at h
    simp [rowEval, step40] at h
    exact h
  have step42 : a 554976 = false := by
    have h := row_true sat 42 (by decide +kernel)
    change rowEval a [(554976, false), (554973, true)] = true at h
    simp [rowEval, step41] at h
    exact h
  have step43 : a 554979 = false := by
    have h := row_true sat 43 (by decide +kernel)
    change rowEval a [(554979, false), (554976, true)] = true at h
    simp [rowEval, step42] at h
    exact h
  have step44 : a 554982 = false := by
    have h := row_true sat 44 (by decide +kernel)
    change rowEval a [(554982, false), (554979, true)] = true at h
    simp [rowEval, step43] at h
    exact h
  have step45 : a 554984 = false := by
    have h := row_true sat 45 (by decide +kernel)
    change rowEval a [(554984, false), (554982, true)] = true at h
    simp [rowEval, step44] at h
    exact h
  have step46 : a 554987 = false := by
    have h := row_true sat 46 (by decide +kernel)
    change rowEval a [(554987, false), (554984, true)] = true at h
    simp [rowEval, step45] at h
    exact h
  have step47 : a 554990 = false := by
    have h := row_true sat 47 (by decide +kernel)
    change rowEval a [(554990, false), (554987, true)] = true at h
    simp [rowEval, step46] at h
    exact h
  have step48 : a 554993 = false := by
    have h := row_true sat 48 (by decide +kernel)
    change rowEval a [(554993, false), (554990, true)] = true at h
    simp [rowEval, step47] at h
    exact h
  have step49 : a 554996 = false := by
    have h := row_true sat 49 (by decide +kernel)
    change rowEval a [(554996, false), (554993, true)] = true at h
    simp [rowEval, step48] at h
    exact h
  have step50 : a 554999 = false := by
    have h := row_true sat 50 (by decide +kernel)
    change rowEval a [(554999, false), (554996, true)] = true at h
    simp [rowEval, step49] at h
    exact h
  have step51 : a 555002 = false := by
    have h := row_true sat 51 (by decide +kernel)
    change rowEval a [(555002, false), (554999, true)] = true at h
    simp [rowEval, step50] at h
    exact h
  have step52 : a 555005 = false := by
    have h := row_true sat 52 (by decide +kernel)
    change rowEval a [(555005, false), (555002, true)] = true at h
    simp [rowEval, step51] at h
    exact h
  have step53 : a 555008 = false := by
    have h := row_true sat 53 (by decide +kernel)
    change rowEval a [(555008, false), (555005, true)] = true at h
    simp [rowEval, step52] at h
    exact h
  have step54 : a 555011 = false := by
    have h := row_true sat 54 (by decide +kernel)
    change rowEval a [(555011, false), (555008, true)] = true at h
    simp [rowEval, step53] at h
    exact h
  have step55 : a 555014 = false := by
    have h := row_true sat 55 (by decide +kernel)
    change rowEval a [(555014, false), (555011, true)] = true at h
    simp [rowEval, step54] at h
    exact h
  have step56 : a 555016 = false := by
    have h := row_true sat 56 (by decide +kernel)
    change rowEval a [(555016, false), (555014, true)] = true at h
    simp [rowEval, step55] at h
    exact h
  have step57 : a 555018 = false := by
    have h := row_true sat 57 (by decide +kernel)
    change rowEval a [(555018, false), (555016, true)] = true at h
    simp [rowEval, step56] at h
    exact h
  have step58 : a 555021 = false := by
    have h := row_true sat 58 (by decide +kernel)
    change rowEval a [(555021, false), (555018, true)] = true at h
    simp [rowEval, step57] at h
    exact h
  have step59 : a 555024 = false := by
    have h := row_true sat 59 (by decide +kernel)
    change rowEval a [(555024, false), (555021, true)] = true at h
    simp [rowEval, step58] at h
    exact h
  have step60 : a 555027 = false := by
    have h := row_true sat 60 (by decide +kernel)
    change rowEval a [(555027, false), (555024, true)] = true at h
    simp [rowEval, step59] at h
    exact h
  have step61 : a 555030 = false := by
    have h := row_true sat 61 (by decide +kernel)
    change rowEval a [(555030, false), (555027, true)] = true at h
    simp [rowEval, step60] at h
    exact h
  have step62 : a 555033 = false := by
    have h := row_true sat 62 (by decide +kernel)
    change rowEval a [(555033, false), (555030, true)] = true at h
    simp [rowEval, step61] at h
    exact h
  have step63 : a 555036 = false := by
    have h := row_true sat 63 (by decide +kernel)
    change rowEval a [(555036, false), (555033, true)] = true at h
    simp [rowEval, step62] at h
    exact h
  have step64 : a 555039 = false := by
    have h := row_true sat 64 (by decide +kernel)
    change rowEval a [(555039, false), (555036, true)] = true at h
    simp [rowEval, step63] at h
    exact h
  have step65 : a 555042 = false := by
    have h := row_true sat 65 (by decide +kernel)
    change rowEval a [(555042, false), (555039, true)] = true at h
    simp [rowEval, step64] at h
    exact h
  have step66 : a 555044 = false := by
    have h := row_true sat 66 (by decide +kernel)
    change rowEval a [(555044, false), (555042, true)] = true at h
    simp [rowEval, step65] at h
    exact h
  have step67 : a 555046 = false := by
    have h := row_true sat 67 (by decide +kernel)
    change rowEval a [(555046, false), (555044, true)] = true at h
    simp [rowEval, step66] at h
    exact h
  have step68 : a 555048 = false := by
    have h := row_true sat 68 (by decide +kernel)
    change rowEval a [(555048, false), (555046, true)] = true at h
    simp [rowEval, step67] at h
    exact h
  have step69 : a 555051 = false := by
    have h := row_true sat 69 (by decide +kernel)
    change rowEval a [(555051, false), (555048, true)] = true at h
    simp [rowEval, step68] at h
    exact h
  have step70 : a 555054 = false := by
    have h := row_true sat 70 (by decide +kernel)
    change rowEval a [(555054, false), (555051, true)] = true at h
    simp [rowEval, step69] at h
    exact h
  have step71 : a 555057 = false := by
    have h := row_true sat 71 (by decide +kernel)
    change rowEval a [(555057, false), (555054, true)] = true at h
    simp [rowEval, step70] at h
    exact h
  have step72 : a 555060 = false := by
    have h := row_true sat 72 (by decide +kernel)
    change rowEval a [(555060, false), (555057, true)] = true at h
    simp [rowEval, step71] at h
    exact h
  have step73 : a 555063 = false := by
    have h := row_true sat 73 (by decide +kernel)
    change rowEval a [(555063, false), (555060, true)] = true at h
    simp [rowEval, step72] at h
    exact h
  have step74 : a 555066 = false := by
    have h := row_true sat 74 (by decide +kernel)
    change rowEval a [(555066, false), (555063, true)] = true at h
    simp [rowEval, step73] at h
    exact h
  have step75 : a 555068 = false := by
    have h := row_true sat 75 (by decide +kernel)
    change rowEval a [(555068, false), (555066, true)] = true at h
    simp [rowEval, step74] at h
    exact h
  have step76 : a 555070 = false := by
    have h := row_true sat 76 (by decide +kernel)
    change rowEval a [(555070, false), (555068, true)] = true at h
    simp [rowEval, step75] at h
    exact h
  have step77 : a 555072 = false := by
    have h := row_true sat 77 (by decide +kernel)
    change rowEval a [(555072, false), (555070, true)] = true at h
    simp [rowEval, step76] at h
    exact h
  have step78 : a 555074 = false := by
    have h := row_true sat 78 (by decide +kernel)
    change rowEval a [(555074, false), (555072, true)] = true at h
    simp [rowEval, step77] at h
    exact h
  have step79 : a 555077 = false := by
    have h := row_true sat 79 (by decide +kernel)
    change rowEval a [(555077, false), (555074, true)] = true at h
    simp [rowEval, step78] at h
    exact h
  have step80 : a 555080 = false := by
    have h := row_true sat 80 (by decide +kernel)
    change rowEval a [(555080, false), (555077, true)] = true at h
    simp [rowEval, step79] at h
    exact h
  have step81 : a 555083 = false := by
    have h := row_true sat 81 (by decide +kernel)
    change rowEval a [(555083, false), (555080, true)] = true at h
    simp [rowEval, step80] at h
    exact h
  have step82 : a 555086 = false := by
    have h := row_true sat 82 (by decide +kernel)
    change rowEval a [(555086, false), (555083, true)] = true at h
    simp [rowEval, step81] at h
    exact h
  have step83 : a 555088 = false := by
    have h := row_true sat 83 (by decide +kernel)
    change rowEval a [(555088, false), (555086, true)] = true at h
    simp [rowEval, step82] at h
    exact h
  have step84 : a 555090 = false := by
    have h := row_true sat 84 (by decide +kernel)
    change rowEval a [(555090, false), (555088, true)] = true at h
    simp [rowEval, step83] at h
    exact h
  have step85 : a 555092 = false := by
    have h := row_true sat 85 (by decide +kernel)
    change rowEval a [(555092, false), (555090, true)] = true at h
    simp [rowEval, step84] at h
    exact h
  have step86 : a 555094 = false := by
    have h := row_true sat 86 (by decide +kernel)
    change rowEval a [(555094, false), (555092, true)] = true at h
    simp [rowEval, step85] at h
    exact h
  have step87 : a 555096 = false := by
    have h := row_true sat 87 (by decide +kernel)
    change rowEval a [(555096, false), (555094, true)] = true at h
    simp [rowEval, step86] at h
    exact h
  have step88 : a 555099 = false := by
    have h := row_true sat 88 (by decide +kernel)
    change rowEval a [(555099, false), (555096, true)] = true at h
    simp [rowEval, step87] at h
    exact h
  have step89 : a 555102 = false := by
    have h := row_true sat 89 (by decide +kernel)
    change rowEval a [(555102, false), (555099, true)] = true at h
    simp [rowEval, step88] at h
    exact h
  have step90 : a 555104 = false := by
    have h := row_true sat 90 (by decide +kernel)
    change rowEval a [(555104, false), (555102, true)] = true at h
    simp [rowEval, step89] at h
    exact h
  have step91 : a 555106 = false := by
    have h := row_true sat 91 (by decide +kernel)
    change rowEval a [(555106, false), (555104, true)] = true at h
    simp [rowEval, step90] at h
    exact h
  have step92 : a 555108 = false := by
    have h := row_true sat 92 (by decide +kernel)
    change rowEval a [(555108, false), (555106, true)] = true at h
    simp [rowEval, step91] at h
    exact h
  have step93 : a 555110 = false := by
    have h := row_true sat 93 (by decide +kernel)
    change rowEval a [(555110, false), (555108, true)] = true at h
    simp [rowEval, step92] at h
    exact h
  have step94 : a 555112 = false := by
    have h := row_true sat 94 (by decide +kernel)
    change rowEval a [(555112, false), (555110, true)] = true at h
    simp [rowEval, step93] at h
    exact h
  have step95 : a 555114 = false := by
    have h := row_true sat 95 (by decide +kernel)
    change rowEval a [(555114, false), (555112, true)] = true at h
    simp [rowEval, step94] at h
    exact h
  have step96 : a 555117 = false := by
    have h := row_true sat 96 (by decide +kernel)
    change rowEval a [(555117, false), (555114, true)] = true at h
    simp [rowEval, step95] at h
    exact h
  have step97 : a 555119 = false := by
    have h := row_true sat 97 (by decide +kernel)
    change rowEval a [(555119, false), (555117, true)] = true at h
    simp [rowEval, step96] at h
    exact h
  have step98 : a 555121 = false := by
    have h := row_true sat 98 (by decide +kernel)
    change rowEval a [(555121, false), (555119, true)] = true at h
    simp [rowEval, step97] at h
    exact h
  have step99 : a 555123 = false := by
    have h := row_true sat 99 (by decide +kernel)
    change rowEval a [(555123, false), (555121, true)] = true at h
    simp [rowEval, step98] at h
    exact h
  have step100 : a 555125 = false := by
    have h := row_true sat 100 (by decide +kernel)
    change rowEval a [(555125, false), (555123, true)] = true at h
    simp [rowEval, step99] at h
    exact h
  have step101 : a 555127 = false := by
    have h := row_true sat 101 (by decide +kernel)
    change rowEval a [(555127, false), (555125, true)] = true at h
    simp [rowEval, step100] at h
    exact h
  have step102 : a 555129 = false := by
    have h := row_true sat 102 (by decide +kernel)
    change rowEval a [(555129, false), (555127, true)] = true at h
    simp [rowEval, step101] at h
    exact h
  have step103 : a 555131 = false := by
    have h := row_true sat 103 (by decide +kernel)
    change rowEval a [(555131, false), (555129, true)] = true at h
    simp [rowEval, step102] at h
    exact h
  have step104 : a 555133 = false := by
    have h := row_true sat 104 (by decide +kernel)
    change rowEval a [(555133, false), (555131, true)] = true at h
    simp [rowEval, step103] at h
    exact h
  have step105 : a 555135 = false := by
    have h := row_true sat 105 (by decide +kernel)
    change rowEval a [(555135, false), (555133, true)] = true at h
    simp [rowEval, step104] at h
    exact h
  have step106 : a 555137 = false := by
    have h := row_true sat 106 (by decide +kernel)
    change rowEval a [(555137, false), (555135, true)] = true at h
    simp [rowEval, step105] at h
    exact h
  have step107 : a 555139 = false := by
    have h := row_true sat 107 (by decide +kernel)
    change rowEval a [(555139, false), (555137, true)] = true at h
    simp [rowEval, step106] at h
    exact h
  have step108 : a 555141 = false := by
    have h := row_true sat 108 (by decide +kernel)
    change rowEval a [(555141, false), (555139, true)] = true at h
    simp [rowEval, step107] at h
    exact h
  have step109 : a 555143 = false := by
    have h := row_true sat 109 (by decide +kernel)
    change rowEval a [(555143, false), (555141, true)] = true at h
    simp [rowEval, step108] at h
    exact h
  have step110 : a 555145 = false := by
    have h := row_true sat 110 (by decide +kernel)
    change rowEval a [(555145, false), (555143, true)] = true at h
    simp [rowEval, step109] at h
    exact h
  have step111 : a 555147 = false := by
    have h := row_true sat 111 (by decide +kernel)
    change rowEval a [(555147, false), (555145, true)] = true at h
    simp [rowEval, step110] at h
    exact h
  have step112 : a 555149 = false := by
    have h := row_true sat 112 (by decide +kernel)
    change rowEval a [(555149, false), (555147, true)] = true at h
    simp [rowEval, step111] at h
    exact h
  have step113 : a 555151 = false := by
    have h := row_true sat 113 (by decide +kernel)
    change rowEval a [(555151, false), (555149, true)] = true at h
    simp [rowEval, step112] at h
    exact h
  have step114 : a 555153 = false := by
    have h := row_true sat 114 (by decide +kernel)
    change rowEval a [(555153, false), (555151, true)] = true at h
    simp [rowEval, step113] at h
    exact h
  have step115 : a 555155 = false := by
    have h := row_true sat 115 (by decide +kernel)
    change rowEval a [(555155, false), (555153, true)] = true at h
    simp [rowEval, step114] at h
    exact h
  have step116 : a 555157 = false := by
    have h := row_true sat 116 (by decide +kernel)
    change rowEval a [(555157, false), (555155, true)] = true at h
    simp [rowEval, step115] at h
    exact h
  have step117 : a 555159 = false := by
    have h := row_true sat 117 (by decide +kernel)
    change rowEval a [(555159, false), (555157, true)] = true at h
    simp [rowEval, step116] at h
    exact h
  have step118 : a 555161 = false := by
    have h := row_true sat 118 (by decide +kernel)
    change rowEval a [(555161, false), (555159, true)] = true at h
    simp [rowEval, step117] at h
    exact h
  have step119 : a 555163 = false := by
    have h := row_true sat 119 (by decide +kernel)
    change rowEval a [(555163, false), (555161, true)] = true at h
    simp [rowEval, step118] at h
    exact h
  have step120 : a 555165 = false := by
    have h := row_true sat 120 (by decide +kernel)
    change rowEval a [(555165, false), (555163, true)] = true at h
    simp [rowEval, step119] at h
    exact h
  have step121 : a 555167 = false := by
    have h := row_true sat 121 (by decide +kernel)
    change rowEval a [(555167, false), (555165, true)] = true at h
    simp [rowEval, step120] at h
    exact h
  have step122 : a 555169 = false := by
    have h := row_true sat 122 (by decide +kernel)
    change rowEval a [(555169, false), (555167, true)] = true at h
    simp [rowEval, step121] at h
    exact h
  have step123 : a 555171 = false := by
    have h := row_true sat 123 (by decide +kernel)
    change rowEval a [(555171, false), (555169, true)] = true at h
    simp [rowEval, step122] at h
    exact h
  have step124 : a 555173 = false := by
    have h := row_true sat 124 (by decide +kernel)
    change rowEval a [(555173, false), (555171, true)] = true at h
    simp [rowEval, step123] at h
    exact h
  have step125 : a 555176 = false := by
    have h := row_true sat 125 (by decide +kernel)
    change rowEval a [(555176, false), (555173, true)] = true at h
    simp [rowEval, step124] at h
    exact h
  have step126 : a 555179 = false := by
    have h := row_true sat 126 (by decide +kernel)
    change rowEval a [(555179, false), (555176, true)] = true at h
    simp [rowEval, step125] at h
    exact h
  have step127 : a 555182 = false := by
    have h := row_true sat 127 (by decide +kernel)
    change rowEval a [(555182, false), (555179, true)] = true at h
    simp [rowEval, step126] at h
    exact h
  have step128 : a 555185 = false := by
    have h := row_true sat 128 (by decide +kernel)
    change rowEval a [(555185, false), (555182, true)] = true at h
    simp [rowEval, step127] at h
    exact h
  have step129 : a 555188 = false := by
    have h := row_true sat 129 (by decide +kernel)
    change rowEval a [(555188, false), (555185, true)] = true at h
    simp [rowEval, step128] at h
    exact h
  have step130 : a 555187 = false := by
    have h := row_true sat 130 (by decide +kernel)
    change rowEval a [(555187, false), (555188, true)] = true at h
    simp [rowEval, step129] at h
    exact h
  have step131 : a 555184 = false := by
    have h := row_true sat 131 (by decide +kernel)
    change rowEval a [(555184, false), (555185, true)] = true at h
    simp [rowEval, step128] at h
    exact h
  have step132 : a 555181 = false := by
    have h := row_true sat 132 (by decide +kernel)
    change rowEval a [(555181, false), (555182, true)] = true at h
    simp [rowEval, step127] at h
    exact h
  have step133 : a 555178 = false := by
    have h := row_true sat 133 (by decide +kernel)
    change rowEval a [(555178, false), (555179, true)] = true at h
    simp [rowEval, step126] at h
    exact h
  have step134 : a 555175 = false := by
    have h := row_true sat 134 (by decide +kernel)
    change rowEval a [(555175, false), (555176, true)] = true at h
    simp [rowEval, step125] at h
    exact h
  have step135 : a 555172 = false := by
    have h := row_true sat 135 (by decide +kernel)
    change rowEval a [(555172, false), (555173, true)] = true at h
    simp [rowEval, step124] at h
    exact h
  have step136 : a 555170 = false := by
    have h := row_true sat 136 (by decide +kernel)
    change rowEval a [(555170, false), (555171, true)] = true at h
    simp [rowEval, step123] at h
    exact h
  have step137 : a 555168 = false := by
    have h := row_true sat 137 (by decide +kernel)
    change rowEval a [(555168, false), (555169, true)] = true at h
    simp [rowEval, step122] at h
    exact h
  have step138 : a 555166 = false := by
    have h := row_true sat 138 (by decide +kernel)
    change rowEval a [(555166, false), (555167, true)] = true at h
    simp [rowEval, step121] at h
    exact h
  have step139 : a 555164 = false := by
    have h := row_true sat 139 (by decide +kernel)
    change rowEval a [(555164, false), (555165, true)] = true at h
    simp [rowEval, step120] at h
    exact h
  have step140 : a 555162 = false := by
    have h := row_true sat 140 (by decide +kernel)
    change rowEval a [(555162, false), (555163, true)] = true at h
    simp [rowEval, step119] at h
    exact h
  have step141 : a 555160 = false := by
    have h := row_true sat 141 (by decide +kernel)
    change rowEval a [(555160, false), (555161, true)] = true at h
    simp [rowEval, step118] at h
    exact h
  have step142 : a 555158 = false := by
    have h := row_true sat 142 (by decide +kernel)
    change rowEval a [(555158, false), (555159, true)] = true at h
    simp [rowEval, step117] at h
    exact h
  have step143 : a 555156 = false := by
    have h := row_true sat 143 (by decide +kernel)
    change rowEval a [(555156, false), (555157, true)] = true at h
    simp [rowEval, step116] at h
    exact h
  have step144 : a 555154 = false := by
    have h := row_true sat 144 (by decide +kernel)
    change rowEval a [(555154, false), (555155, true)] = true at h
    simp [rowEval, step115] at h
    exact h
  have step145 : a 555152 = false := by
    have h := row_true sat 145 (by decide +kernel)
    change rowEval a [(555152, false), (555153, true)] = true at h
    simp [rowEval, step114] at h
    exact h
  have step146 : a 555150 = false := by
    have h := row_true sat 146 (by decide +kernel)
    change rowEval a [(555150, false), (555151, true)] = true at h
    simp [rowEval, step113] at h
    exact h
  have step147 : a 555148 = false := by
    have h := row_true sat 147 (by decide +kernel)
    change rowEval a [(555148, false), (555149, true)] = true at h
    simp [rowEval, step112] at h
    exact h
  have step148 : a 555146 = false := by
    have h := row_true sat 148 (by decide +kernel)
    change rowEval a [(555146, false), (555147, true)] = true at h
    simp [rowEval, step111] at h
    exact h
  have step149 : a 555144 = false := by
    have h := row_true sat 149 (by decide +kernel)
    change rowEval a [(555144, false), (555145, true)] = true at h
    simp [rowEval, step110] at h
    exact h
  have step150 : a 555142 = false := by
    have h := row_true sat 150 (by decide +kernel)
    change rowEval a [(555142, false), (555143, true)] = true at h
    simp [rowEval, step109] at h
    exact h
  have step151 : a 555140 = false := by
    have h := row_true sat 151 (by decide +kernel)
    change rowEval a [(555140, false), (555141, true)] = true at h
    simp [rowEval, step108] at h
    exact h
  have step152 : a 555138 = false := by
    have h := row_true sat 152 (by decide +kernel)
    change rowEval a [(555138, false), (555139, true)] = true at h
    simp [rowEval, step107] at h
    exact h
  have step153 : a 555136 = false := by
    have h := row_true sat 153 (by decide +kernel)
    change rowEval a [(555136, false), (555137, true)] = true at h
    simp [rowEval, step106] at h
    exact h
  have step154 : a 555134 = false := by
    have h := row_true sat 154 (by decide +kernel)
    change rowEval a [(555134, false), (555135, true)] = true at h
    simp [rowEval, step105] at h
    exact h
  have step155 : a 555132 = false := by
    have h := row_true sat 155 (by decide +kernel)
    change rowEval a [(555132, false), (555133, true)] = true at h
    simp [rowEval, step104] at h
    exact h
  have step156 : a 555130 = false := by
    have h := row_true sat 156 (by decide +kernel)
    change rowEval a [(555130, false), (555131, true)] = true at h
    simp [rowEval, step103] at h
    exact h
  have step157 : a 555128 = false := by
    have h := row_true sat 157 (by decide +kernel)
    change rowEval a [(555128, false), (555129, true)] = true at h
    simp [rowEval, step102] at h
    exact h
  have step158 : a 555126 = false := by
    have h := row_true sat 158 (by decide +kernel)
    change rowEval a [(555126, false), (555127, true)] = true at h
    simp [rowEval, step101] at h
    exact h
  have step159 : a 555124 = false := by
    have h := row_true sat 159 (by decide +kernel)
    change rowEval a [(555124, false), (555125, true)] = true at h
    simp [rowEval, step100] at h
    exact h
  have step160 : a 555122 = false := by
    have h := row_true sat 160 (by decide +kernel)
    change rowEval a [(555122, false), (555123, true)] = true at h
    simp [rowEval, step99] at h
    exact h
  have step161 : a 555120 = false := by
    have h := row_true sat 161 (by decide +kernel)
    change rowEval a [(555120, false), (555121, true)] = true at h
    simp [rowEval, step98] at h
    exact h
  have step162 : a 555118 = false := by
    have h := row_true sat 162 (by decide +kernel)
    change rowEval a [(555118, false), (555119, true)] = true at h
    simp [rowEval, step97] at h
    exact h
  have step163 : a 555116 = false := by
    have h := row_true sat 163 (by decide +kernel)
    change rowEval a [(555116, false), (555117, true)] = true at h
    simp [rowEval, step96] at h
    exact h
  have step164 : a 555113 = false := by
    have h := row_true sat 164 (by decide +kernel)
    change rowEval a [(555113, false), (555114, true)] = true at h
    simp [rowEval, step95] at h
    exact h
  have step165 : a 555111 = false := by
    have h := row_true sat 165 (by decide +kernel)
    change rowEval a [(555111, false), (555112, true)] = true at h
    simp [rowEval, step94] at h
    exact h
  have step166 : a 555109 = false := by
    have h := row_true sat 166 (by decide +kernel)
    change rowEval a [(555109, false), (555110, true)] = true at h
    simp [rowEval, step93] at h
    exact h
  have step167 : a 555107 = false := by
    have h := row_true sat 167 (by decide +kernel)
    change rowEval a [(555107, false), (555108, true)] = true at h
    simp [rowEval, step92] at h
    exact h
  have step168 : a 555105 = false := by
    have h := row_true sat 168 (by decide +kernel)
    change rowEval a [(555105, false), (555106, true)] = true at h
    simp [rowEval, step91] at h
    exact h
  have step169 : a 555103 = false := by
    have h := row_true sat 169 (by decide +kernel)
    change rowEval a [(555103, false), (555104, true)] = true at h
    simp [rowEval, step90] at h
    exact h
  have step170 : a 555101 = false := by
    have h := row_true sat 170 (by decide +kernel)
    change rowEval a [(555101, false), (555102, true)] = true at h
    simp [rowEval, step89] at h
    exact h
  have step171 : a 555098 = false := by
    have h := row_true sat 171 (by decide +kernel)
    change rowEval a [(555098, false), (555099, true)] = true at h
    simp [rowEval, step88] at h
    exact h
  have step172 : a 555095 = false := by
    have h := row_true sat 172 (by decide +kernel)
    change rowEval a [(555095, false), (555096, true)] = true at h
    simp [rowEval, step87] at h
    exact h
  have step173 : a 555093 = false := by
    have h := row_true sat 173 (by decide +kernel)
    change rowEval a [(555093, false), (555094, true)] = true at h
    simp [rowEval, step86] at h
    exact h
  have step174 : a 555091 = false := by
    have h := row_true sat 174 (by decide +kernel)
    change rowEval a [(555091, false), (555092, true)] = true at h
    simp [rowEval, step85] at h
    exact h
  have step175 : a 555089 = false := by
    have h := row_true sat 175 (by decide +kernel)
    change rowEval a [(555089, false), (555090, true)] = true at h
    simp [rowEval, step84] at h
    exact h
  have step176 : a 555087 = false := by
    have h := row_true sat 176 (by decide +kernel)
    change rowEval a [(555087, false), (555088, true)] = true at h
    simp [rowEval, step83] at h
    exact h
  have step177 : a 555085 = false := by
    have h := row_true sat 177 (by decide +kernel)
    change rowEval a [(555085, false), (555086, true)] = true at h
    simp [rowEval, step82] at h
    exact h
  have step178 : a 555082 = false := by
    have h := row_true sat 178 (by decide +kernel)
    change rowEval a [(555082, false), (555083, true)] = true at h
    simp [rowEval, step81] at h
    exact h
  have step179 : a 555079 = false := by
    have h := row_true sat 179 (by decide +kernel)
    change rowEval a [(555079, false), (555080, true)] = true at h
    simp [rowEval, step80] at h
    exact h
  have step180 : a 555076 = false := by
    have h := row_true sat 180 (by decide +kernel)
    change rowEval a [(555076, false), (555077, true)] = true at h
    simp [rowEval, step79] at h
    exact h
  have step181 : a 555073 = false := by
    have h := row_true sat 181 (by decide +kernel)
    change rowEval a [(555073, false), (555074, true)] = true at h
    simp [rowEval, step78] at h
    exact h
  have step182 : a 555071 = false := by
    have h := row_true sat 182 (by decide +kernel)
    change rowEval a [(555071, false), (555072, true)] = true at h
    simp [rowEval, step77] at h
    exact h
  have step183 : a 555069 = false := by
    have h := row_true sat 183 (by decide +kernel)
    change rowEval a [(555069, false), (555070, true)] = true at h
    simp [rowEval, step76] at h
    exact h
  have step184 : a 555067 = false := by
    have h := row_true sat 184 (by decide +kernel)
    change rowEval a [(555067, false), (555068, true)] = true at h
    simp [rowEval, step75] at h
    exact h
  have step185 : a 555065 = false := by
    have h := row_true sat 185 (by decide +kernel)
    change rowEval a [(555065, false), (555066, true)] = true at h
    simp [rowEval, step74] at h
    exact h
  have step186 : a 555062 = false := by
    have h := row_true sat 186 (by decide +kernel)
    change rowEval a [(555062, false), (555063, true)] = true at h
    simp [rowEval, step73] at h
    exact h
  have step187 : a 555059 = false := by
    have h := row_true sat 187 (by decide +kernel)
    change rowEval a [(555059, false), (555060, true)] = true at h
    simp [rowEval, step72] at h
    exact h
  have step188 : a 555056 = false := by
    have h := row_true sat 188 (by decide +kernel)
    change rowEval a [(555056, false), (555057, true)] = true at h
    simp [rowEval, step71] at h
    exact h
  have step189 : a 555053 = false := by
    have h := row_true sat 189 (by decide +kernel)
    change rowEval a [(555053, false), (555054, true)] = true at h
    simp [rowEval, step70] at h
    exact h
  have step190 : a 555050 = false := by
    have h := row_true sat 190 (by decide +kernel)
    change rowEval a [(555050, false), (555051, true)] = true at h
    simp [rowEval, step69] at h
    exact h
  have step191 : a 555047 = false := by
    have h := row_true sat 191 (by decide +kernel)
    change rowEval a [(555047, false), (555048, true)] = true at h
    simp [rowEval, step68] at h
    exact h
  have step192 : a 555045 = false := by
    have h := row_true sat 192 (by decide +kernel)
    change rowEval a [(555045, false), (555046, true)] = true at h
    simp [rowEval, step67] at h
    exact h
  have step193 : a 555043 = false := by
    have h := row_true sat 193 (by decide +kernel)
    change rowEval a [(555043, false), (555044, true)] = true at h
    simp [rowEval, step66] at h
    exact h
  have step194 : a 555041 = false := by
    have h := row_true sat 194 (by decide +kernel)
    change rowEval a [(555041, false), (555042, true)] = true at h
    simp [rowEval, step65] at h
    exact h
  have step195 : a 555038 = false := by
    have h := row_true sat 195 (by decide +kernel)
    change rowEval a [(555038, false), (555039, true)] = true at h
    simp [rowEval, step64] at h
    exact h
  have step196 : a 555035 = false := by
    have h := row_true sat 196 (by decide +kernel)
    change rowEval a [(555035, false), (555036, true)] = true at h
    simp [rowEval, step63] at h
    exact h
  have step197 : a 555032 = false := by
    have h := row_true sat 197 (by decide +kernel)
    change rowEval a [(555032, false), (555033, true)] = true at h
    simp [rowEval, step62] at h
    exact h
  have step198 : a 555029 = false := by
    have h := row_true sat 198 (by decide +kernel)
    change rowEval a [(555029, false), (555030, true)] = true at h
    simp [rowEval, step61] at h
    exact h
  have step199 : a 555026 = false := by
    have h := row_true sat 199 (by decide +kernel)
    change rowEval a [(555026, false), (555027, true)] = true at h
    simp [rowEval, step60] at h
    exact h
  have step200 : a 555023 = false := by
    have h := row_true sat 200 (by decide +kernel)
    change rowEval a [(555023, false), (555024, true)] = true at h
    simp [rowEval, step59] at h
    exact h
  have step201 : a 555020 = false := by
    have h := row_true sat 201 (by decide +kernel)
    change rowEval a [(555020, false), (555021, true)] = true at h
    simp [rowEval, step58] at h
    exact h
  have step202 : a 555017 = false := by
    have h := row_true sat 202 (by decide +kernel)
    change rowEval a [(555017, false), (555018, true)] = true at h
    simp [rowEval, step57] at h
    exact h
  have step203 : a 555015 = false := by
    have h := row_true sat 203 (by decide +kernel)
    change rowEval a [(555015, false), (555016, true)] = true at h
    simp [rowEval, step56] at h
    exact h
  have step204 : a 555013 = false := by
    have h := row_true sat 204 (by decide +kernel)
    change rowEval a [(555013, false), (555014, true)] = true at h
    simp [rowEval, step55] at h
    exact h
  have step205 : a 555010 = false := by
    have h := row_true sat 205 (by decide +kernel)
    change rowEval a [(555010, false), (555011, true)] = true at h
    simp [rowEval, step54] at h
    exact h
  have step206 : a 555007 = false := by
    have h := row_true sat 206 (by decide +kernel)
    change rowEval a [(555007, false), (555008, true)] = true at h
    simp [rowEval, step53] at h
    exact h
  have step207 : a 555004 = false := by
    have h := row_true sat 207 (by decide +kernel)
    change rowEval a [(555004, false), (555005, true)] = true at h
    simp [rowEval, step52] at h
    exact h
  have step208 : a 555001 = false := by
    have h := row_true sat 208 (by decide +kernel)
    change rowEval a [(555001, false), (555002, true)] = true at h
    simp [rowEval, step51] at h
    exact h
  have step209 : a 554998 = false := by
    have h := row_true sat 209 (by decide +kernel)
    change rowEval a [(554998, false), (554999, true)] = true at h
    simp [rowEval, step50] at h
    exact h
  have step210 : a 554995 = false := by
    have h := row_true sat 210 (by decide +kernel)
    change rowEval a [(554995, false), (554996, true)] = true at h
    simp [rowEval, step49] at h
    exact h
  have step211 : a 554992 = false := by
    have h := row_true sat 211 (by decide +kernel)
    change rowEval a [(554992, false), (554993, true)] = true at h
    simp [rowEval, step48] at h
    exact h
  have step212 : a 554989 = false := by
    have h := row_true sat 212 (by decide +kernel)
    change rowEval a [(554989, false), (554990, true)] = true at h
    simp [rowEval, step47] at h
    exact h
  have step213 : a 554986 = false := by
    have h := row_true sat 213 (by decide +kernel)
    change rowEval a [(554986, false), (554987, true)] = true at h
    simp [rowEval, step46] at h
    exact h
  have step214 : a 554983 = false := by
    have h := row_true sat 214 (by decide +kernel)
    change rowEval a [(554983, false), (554984, true)] = true at h
    simp [rowEval, step45] at h
    exact h
  have step215 : a 554981 = false := by
    have h := row_true sat 215 (by decide +kernel)
    change rowEval a [(554981, false), (554982, true)] = true at h
    simp [rowEval, step44] at h
    exact h
  have step216 : a 554978 = false := by
    have h := row_true sat 216 (by decide +kernel)
    change rowEval a [(554978, false), (554979, true)] = true at h
    simp [rowEval, step43] at h
    exact h
  have step217 : a 554975 = false := by
    have h := row_true sat 217 (by decide +kernel)
    change rowEval a [(554975, false), (554976, true)] = true at h
    simp [rowEval, step42] at h
    exact h
  have step218 : a 554972 = false := by
    have h := row_true sat 218 (by decide +kernel)
    change rowEval a [(554972, false), (554973, true)] = true at h
    simp [rowEval, step41] at h
    exact h
  have step219 : a 554969 = false := by
    have h := row_true sat 219 (by decide +kernel)
    change rowEval a [(554969, false), (554970, true)] = true at h
    simp [rowEval, step40] at h
    exact h
  have step220 : a 554966 = false := by
    have h := row_true sat 220 (by decide +kernel)
    change rowEval a [(554966, false), (554967, true)] = true at h
    simp [rowEval, step39] at h
    exact h
  have step221 : a 554963 = false := by
    have h := row_true sat 221 (by decide +kernel)
    change rowEval a [(554963, false), (554964, true)] = true at h
    simp [rowEval, step38] at h
    exact h
  have step222 : a 554960 = false := by
    have h := row_true sat 222 (by decide +kernel)
    change rowEval a [(554960, false), (554961, true)] = true at h
    simp [rowEval, step37] at h
    exact h
  have step223 : a 554957 = false := by
    have h := row_true sat 223 (by decide +kernel)
    change rowEval a [(554957, false), (554958, true)] = true at h
    simp [rowEval, step36] at h
    exact h
  have step224 : a 554954 = false := by
    have h := row_true sat 224 (by decide +kernel)
    change rowEval a [(554954, false), (554955, true)] = true at h
    simp [rowEval, step35] at h
    exact h
  have step225 : a 554951 = false := by
    have h := row_true sat 225 (by decide +kernel)
    change rowEval a [(554951, false), (554952, true)] = true at h
    simp [rowEval, step34] at h
    exact h
  have step226 : a 554948 = false := by
    have h := row_true sat 226 (by decide +kernel)
    change rowEval a [(554948, false), (554949, true)] = true at h
    simp [rowEval, step33] at h
    exact h
  have step227 : a 554945 = false := by
    have h := row_true sat 227 (by decide +kernel)
    change rowEval a [(554945, false), (554946, true)] = true at h
    simp [rowEval, step32] at h
    exact h
  have step228 : a 554942 = false := by
    have h := row_true sat 228 (by decide +kernel)
    change rowEval a [(554942, false), (554943, true)] = true at h
    simp [rowEval, step31] at h
    exact h
  have step229 : a 554939 = false := by
    have h := row_true sat 229 (by decide +kernel)
    change rowEval a [(554939, false), (554940, true)] = true at h
    simp [rowEval, step30] at h
    exact h
  have step230 : a 554936 = false := by
    have h := row_true sat 230 (by decide +kernel)
    change rowEval a [(554936, false), (554937, true)] = true at h
    simp [rowEval, step29] at h
    exact h
  have step231 : a 554933 = false := by
    have h := row_true sat 231 (by decide +kernel)
    change rowEval a [(554933, false), (554934, true)] = true at h
    simp [rowEval, step28] at h
    exact h
  have step232 : a 554930 = false := by
    have h := row_true sat 232 (by decide +kernel)
    change rowEval a [(554930, false), (554931, true)] = true at h
    simp [rowEval, step27] at h
    exact h
  have step233 : a 554927 = false := by
    have h := row_true sat 233 (by decide +kernel)
    change rowEval a [(554927, false), (554928, true)] = true at h
    simp [rowEval, step26] at h
    exact h
  have step234 : a 554925 = false := by
    have h := row_true sat 234 (by decide +kernel)
    change rowEval a [(554925, false), (554926, true)] = true at h
    simp [rowEval, step25] at h
    exact h
  have step235 : a 554923 = false := by
    have h := row_true sat 235 (by decide +kernel)
    change rowEval a [(554923, false), (554924, true)] = true at h
    simp [rowEval, step24] at h
    exact h
  have step236 : a 554921 = false := by
    have h := row_true sat 236 (by decide +kernel)
    change rowEval a [(554921, false), (554922, true)] = true at h
    simp [rowEval, step23] at h
    exact h
  have step237 : a 554919 = false := by
    have h := row_true sat 237 (by decide +kernel)
    change rowEval a [(554919, false), (554920, true)] = true at h
    simp [rowEval, step22] at h
    exact h
  have step238 : a 554917 = false := by
    have h := row_true sat 238 (by decide +kernel)
    change rowEval a [(554917, false), (554918, true)] = true at h
    simp [rowEval, step21] at h
    exact h
  have step239 : a 554915 = false := by
    have h := row_true sat 239 (by decide +kernel)
    change rowEval a [(554915, false), (554916, true)] = true at h
    simp [rowEval, step20] at h
    exact h
  have step240 : a 554913 = false := by
    have h := row_true sat 240 (by decide +kernel)
    change rowEval a [(554913, false), (554914, true)] = true at h
    simp [rowEval, step19] at h
    exact h
  have step241 : a 554910 = false := by
    have h := row_true sat 241 (by decide +kernel)
    change rowEval a [(554910, false), (554911, true)] = true at h
    simp [rowEval, step18] at h
    exact h
  have step242 : a 554907 = false := by
    have h := row_true sat 242 (by decide +kernel)
    change rowEval a [(554907, false), (554908, true)] = true at h
    simp [rowEval, step17] at h
    exact h
  have step243 : a 554904 = false := by
    have h := row_true sat 243 (by decide +kernel)
    change rowEval a [(554904, false), (554905, true)] = true at h
    simp [rowEval, step16] at h
    exact h
  have step244 : a 554901 = false := by
    have h := row_true sat 244 (by decide +kernel)
    change rowEval a [(554901, false), (554902, true)] = true at h
    simp [rowEval, step15] at h
    exact h
  have step245 : a 554898 = false := by
    have h := row_true sat 245 (by decide +kernel)
    change rowEval a [(554898, false), (554899, true)] = true at h
    simp [rowEval, step14] at h
    exact h
  have step246 : a 554895 = false := by
    have h := row_true sat 246 (by decide +kernel)
    change rowEval a [(554895, false), (554896, true)] = true at h
    simp [rowEval, step13] at h
    exact h
  have step247 : a 554892 = false := by
    have h := row_true sat 247 (by decide +kernel)
    change rowEval a [(554892, false), (554893, true)] = true at h
    simp [rowEval, step12] at h
    exact h
  have step248 : a 554890 = false := by
    have h := row_true sat 248 (by decide +kernel)
    change rowEval a [(554890, false), (554891, true)] = true at h
    simp [rowEval, step11] at h
    exact h
  have step249 : a 554888 = false := by
    have h := row_true sat 249 (by decide +kernel)
    change rowEval a [(554888, false), (554889, true)] = true at h
    simp [rowEval, step10] at h
    exact h
  have step250 : a 554886 = false := by
    have h := row_true sat 250 (by decide +kernel)
    change rowEval a [(554886, false), (554887, true)] = true at h
    simp [rowEval, step9] at h
    exact h
  have step251 : a 554884 = false := by
    have h := row_true sat 251 (by decide +kernel)
    change rowEval a [(554884, false), (554885, true)] = true at h
    simp [rowEval, step8] at h
    exact h
  have step252 : a 554882 = false := by
    have h := row_true sat 252 (by decide +kernel)
    change rowEval a [(554882, false), (554883, true)] = true at h
    simp [rowEval, step7] at h
    exact h
  have step253 : a 554880 = false := by
    have h := row_true sat 253 (by decide +kernel)
    change rowEval a [(554880, false), (554881, true)] = true at h
    simp [rowEval, step6] at h
    exact h
  have step254 : a 554878 = false := by
    have h := row_true sat 254 (by decide +kernel)
    change rowEval a [(554878, false), (554879, true)] = true at h
    simp [rowEval, step5] at h
    exact h
  have step255 : a 554861 = false := by
    have h := row_true sat 255 (by decide +kernel)
    change rowEval a [(554861, false), (554859, true)] = true at h
    simp [rowEval, step4] at h
    exact h
  have step256 : a 554864 = false := by
    have h := row_true sat 256 (by decide +kernel)
    change rowEval a [(554864, false), (554861, true)] = true at h
    simp [rowEval, step255] at h
    exact h
  have step257 : a 554867 = false := by
    have h := row_true sat 257 (by decide +kernel)
    change rowEval a [(554867, false), (554864, true)] = true at h
    simp [rowEval, step256] at h
    exact h
  have step258 : a 554870 = false := by
    have h := row_true sat 258 (by decide +kernel)
    change rowEval a [(554870, false), (554867, true)] = true at h
    simp [rowEval, step257] at h
    exact h
  have step259 : a 554873 = false := by
    have h := row_true sat 259 (by decide +kernel)
    change rowEval a [(554873, false), (554870, true)] = true at h
    simp [rowEval, step258] at h
    exact h
  have step260 : a 554872 = false := by
    have h := row_true sat 260 (by decide +kernel)
    change rowEval a [(554872, false), (554873, true)] = true at h
    simp [rowEval, step259] at h
    exact h
  have step261 : a 554869 = false := by
    have h := row_true sat 261 (by decide +kernel)
    change rowEval a [(554869, false), (554870, true)] = true at h
    simp [rowEval, step258] at h
    exact h
  have step262 : a 554866 = false := by
    have h := row_true sat 262 (by decide +kernel)
    change rowEval a [(554866, false), (554867, true)] = true at h
    simp [rowEval, step257] at h
    exact h
  have step263 : a 554863 = false := by
    have h := row_true sat 263 (by decide +kernel)
    change rowEval a [(554863, false), (554864, true)] = true at h
    simp [rowEval, step256] at h
    exact h
  have step264 : a 554860 = false := by
    have h := row_true sat 264 (by decide +kernel)
    change rowEval a [(554860, false), (554861, true)] = true at h
    simp [rowEval, step255] at h
    exact h
  have step265 : a 554858 = true := by
    have h := row_true sat 265 (by decide +kernel)
    change rowEval a [(5182, true), (554858, true), (554860, true),
      (554863, true), (554866, true), (554869, true), (554872, true),
      (554875, true), (554878, true), (554880, true), (554882, true),
      (554884, true), (554886, true), (554888, true), (554890, true),
      (554892, true), (554895, true), (554898, true), (554901, true),
      (554904, true), (554907, true), (554910, true), (554913, true),
      (554915, true), (554917, true), (554919, true), (554921, true),
      (554923, true), (554925, true), (554927, true), (554930, true),
      (554933, true), (554936, true), (554939, true), (554942, true),
      (554945, true), (554948, true), (554951, true), (554954, true),
      (554957, true), (554960, true), (554963, true), (554966, true),
      (554969, true), (554972, true), (554975, true), (554978, true),
      (554981, true), (554983, true), (554986, true), (554989, true),
      (554992, true), (554995, true), (554998, true), (555001, true),
      (555004, true), (555007, true), (555010, true), (555013, true),
      (555015, true), (555017, true), (555020, true), (555023, true),
      (555026, true), (555029, true), (555032, true), (555035, true),
      (555038, true), (555041, true), (555043, true), (555045, true),
      (555047, true), (555050, true), (555053, true), (555056, true),
      (555059, true), (555062, true), (555065, true), (555067, true),
      (555069, true), (555071, true), (555073, true), (555076, true),
      (555079, true), (555082, true), (555085, true), (555087, true),
      (555089, true), (555091, true), (555093, true), (555095, true),
      (555098, true), (555101, true), (555103, true), (555105, true),
      (555107, true), (555109, true), (555111, true), (555113, true),
      (555116, true), (555118, true), (555120, true), (555122, true),
      (555124, true), (555126, true), (555128, true), (555130, true),
      (555132, true), (555134, true), (555136, true), (555138, true),
      (555140, true), (555142, true), (555144, true), (555146, true),
      (555148, true), (555150, true), (555152, true), (555154, true),
      (555156, true), (555158, true), (555160, true), (555162, true),
      (555164, true), (555166, true), (555168, true), (555170, true),
      (555172, true), (555175, true), (555178, true), (555181, true),
      (555184, true), (555187, true)] = true at h
    simp [rowEval, step2, step264, step263, step262, step261, step260,
      step1, step254, step253, step252, step251, step250, step249,
      step248, step247, step246, step245, step244, step243, step242,
      step241, step240, step239, step238, step237, step236, step235,
      step234, step233, step232, step231, step230, step229, step228,
      step227, step226, step225, step224, step223, step222, step221,
      step220, step219, step218, step217, step216, step215, step214,
      step213, step212, step211, step210, step209, step208, step207,
      step206, step205, step204, step203, step202, step201, step200,
      step199, step198, step197, step196, step195, step194, step193,
      step192, step191, step190, step189, step188, step187, step186,
      step185, step184, step183, step182, step181, step180, step179,
      step178, step177, step176, step175, step174, step173, step172,
      step171, step170, step169, step168, step167, step166, step165,
      step164, step163, step162, step161, step160, step159, step158,
      step157, step156, step155, step154, step153, step152, step151,
      step150, step149, step148, step147, step146, step145, step144,
      step143, step142, step141, step140, step139, step138, step137,
      step136, step135, step134, step133, step132, step131, step130]
      at h
    exact h
  have h := row_true sat 266 (by decide +kernel)
  change rowEval a [(554858, false), (554859, true)] = true at h
  simp [rowEval, step265, step4] at h

end SongBranchZero

#print axioms SongBranchZero.core_unsat
