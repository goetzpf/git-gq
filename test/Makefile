TOP:=$(shell pwd)
GIT_GQ=$(TOP)/../src/git_gq/git_gq.py

HASH=\#

# The list of tests and their order is taken from file "TESTS":
shell_tests:= $(shell grep -v '^$(HASH)\|^X' TESTS | sed -e 's/ .*//')

# *.sh are the shell scripts:
shell_tests_sh:= $(addsuffix .sh, $(shell_tests))

# *.tst are pseudo files:
shell_tests_tst:= $(addsuffix .tst, $(shell_tests))

all: $(shell_tests_tst)

# sample git repo must be created
repo.stamp:
	mkdir repo
	echo "A readme file" > repo/README.txt
	echo -e '#!/bin/bash\n\necho HOHO\n' > repo/script.sh
	chmod u+x repo/script.sh
	git -C repo init > /dev/null 2>&1
	echo 'Makefile' > repo/.gitignore
	echo '/test*' >> repo/.gitignore
	echo '*.tst' >> repo/.gitignore
	echo '*.log' >> repo/.gitignore
	git -C repo add README.txt script.sh .gitignore > /dev/null
	git -C repo commit -m 'initial commit' > /dev/null
	touch $@

clean:
	rm -rf repo.stamp repo
	rm -rf tmp_*
	rm -rf *.out *.tst

# make TESTNAME.clean removes created data for a single test,
# example: make git_gq_continue.clean
%.clean:
	rm -rf tmp_$*
	rm -f $*.tst $*.out

# how to generate an out file:
%.out: %.sh repo.stamp
	@echo "Test $*" >&2
	bash ./$< $(GIT_GQ) > $@

# make TESTNAME.remake runs a test again and re-creates the *.out file:
%.remake: %.clean
	bash ./$*.sh $(GIT_GQ) > $*.out

# make TESTNAME.run runs a test and prints it's output directly to the console:
%.run: %.clean
	@bash ./$*.sh $(GIT_GQ)

# how to perform a shell test:
$(shell_tests_tst): %.tst: %.sh %.ok %.out
	@diff $(wordlist 2, 3, $+)
	@touch $@

git_gq_add_2.out: git_gq_init.tst
git_gq_pop.out: git_gq_add_2.tst
git_gq_push.out: git_gq_pop.tst
git_gq_pop_all.out: git_gq_add_2.tst
git_gq_push_all.out: git_gq_pop_all.tst
git_gq_pop_push_null.out: git_gq_add_2.tst
git_gq_pop_all_push_all.out: git_gq_add_2.tst
git_gq_pop_reorder_push.out: git_gq_add_2.tst
git_gq_new.out: git_gq_add_2.tst
git_gq_applied_unapplied.out: git_gq_new.tst
git_gq_refresh.out: git_gq_add_2.tst
git_gq_mv_refresh.out: git_gq_add_2.tst
git_gq_goto.out: git_gq_new.tst
git_gq_fold.out: git_gq_add_2.tst
git_gq_fold2.out: git_gq_add_2.tst
git_gq_record.out: git_gq_add_2.tst
git_gq_delete.out: git_gq_new.tst
git_gq_qname.out: git_gq_add_2.tst
git_gq_show.out: git_gq_new.tst
git_gq_continue.out: git_gq_add_2.tst
git_gq_abort.out: git_gq_add_2.tst
git_gq_conflict_err.out: git_gq_add_2.tst
git_gq_clear_conflict.out: git_gq_add_2.tst
git_gq_glog.out: git_gq_add_2.tst
git_gq_backup.out: git_gq_new.tst
git_gq_backup_restore_revert.out: git_gq_new.tst
git_gq_backup_restore_revert-2.out: git_gq_add_2.tst
git_gq_export.out: git_gq_add_2.tst
git_gq_import.out: git_gq_add_2.tst
git_gq_parent.out: git_gq_add_2.tst
git_gq_pop_tracking_err.out: git_gq_add_2.tst

