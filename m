Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507522;
	b=u48GVUGSPJdJ6oJ9Cej5ceaGvD6szp/EoFMvL/0T9ea0a7Le6YMztL//0I4TrrMrrHYP
	 NID+uCRqNwhn+50yt7zZoSIqzD2m1Lvu2DaFRG7+RICFy0+kWZgoz3poT91klkPilMbR3
	 DwtTDT3RpoWCtsOSWP13M7y5YD701WQsFuG2yT0xJB5eO4JOJXMnta8/3MkBFAUurjCZy
	 PyvMzlx6O6qdxcXxArox7PUTPttmTQVEml96v+55yIbnzWUVL2V/8OvOagZfeOLB9bGwF
	 McUUUcmNkjjLjj7HsuRg5ZunQWkYb+u7Y7MezOUuij538evU5ASKwVe2BTQVPWer5qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507522;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=QMdON+VppTYB42Szlxt1bXlf7idVw4EZiz9v9SUcY/Q=;
	b=2sj52kkt6yuH5lNB/FJ9Cf+03k0PIY+hIhJk/qG++fVWiW/zZ5ZWjuLSx+U9uK741rq+
	 gsDkEat1YATWXxCDLr8E2YMmabmkF7/m6yy6nRrbxRU5x5X7r3InP2y27b90DMOU+PS5M
	 iL9Thec7GG4nD3VRf44TWZJnB+g+/oGq49s3Svx6OzfiMOta5LuCsJ0p0WrgxLQqL6TL5
	 k2ivAYyZFThaf9OzagFBt/4BWRZUG8PBDO7QEPNuHmJ3R+Lk/LDaXMD26q2E3pXno57Y6
	 NIBB4eikWck5XHk5WjtfXUGtBLmH32JNg1Rjb9QBZ1MYS7QNsn3jqKxGC1G27sn8skg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.199
Received: from mail-oi2-f7.google.com (mail-oi2-f7.google.com [74.125.231.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A05606A32C
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 11:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A05606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f7.google.com with SMTP id 5614622812f47-4b94bb43008so51285b6e.0
        for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 03:38:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507521; x=1798112321;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QMdON+VppTYB42Szlxt1bXlf7idVw4EZiz9v9SUcY/Q=;
        b=zP97BBoRPALUIZZ2LfDUcrF9FprdnJGwQfhsh408PZ0ICjbW/arIf9F3WLgzPkGft/
         wmio5CXZap30hXA3Z1A/5VbX+EiCecpjEzZdzdly1xea9I4QCVgbPH/JHoyAu9Pxv47r
         rHeua80e0+p9WstW35T9X515lgni258vVhI59OqHrX/QA2hJTvQtJ2LwTjk3ZI75o4KF
         uLDTNH8QBoUxBfaIf7KqSvYiIQaX4NygrhYwGoxjjzlP59s4SfaPAqkGnXfFovtIqkSe
         KHvt0EiqQpcw2vPLCXVIthtq61MQQXlhAtQnOpsKnv4q9OTdXfwG0RuT2mlsnz141wpp
         fV0Q==
X-Forwarded-Encrypted: i=1; AL+hErGMzY/+KOQtdA85FJswUnNmGO4v2l+zN8il2EXEmxoSOpwbWgy0g9/kIV2ZfONo29wXIvS2MeiC@vger.kernel.org
X-Gm-Message-State: AB4q+uE610e+NPFWs5X5SL9eU+Ha2+tWEoG5zumOrBbyoRKALaMTCum3
	eSY5FN6+sv3+zIqFoRn8iOy5hXJW7IekVeXE10ZuJqkm0EJMlOGmHFItc2KW4FJYQ86XsV471Hy
	cNij6OtVD1OmXAkiRacxuRbETwZ9VQQgY8hSmyTCaSEa3ZhYkRkI2Lw85mRk=
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:318b:b0:57d:108f:2461 with SMTP id
 5614622812f47-58272db3fffmr798590b6e.30.1797507521634; Thu, 17 Dec 2026
 03:38:41 -0800 (PST)
Date: Thu, 17 Dec 2026 03:38:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b23c9c1.85da8077.280ac3.0005.GAE@google.com>
Subject: [syzbot] [block?] KASAN: slab-use-after-free Read in bfqq_group
From: syzbot <syzbot+1aa50774379f0420d8f9@syzkaller.appspotmail.com>
To: axboe@kernel.dk, cgroups@vger.kernel.org, josef@toxicpanda.com, 
	lee.tibbert@gmail.com, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, lucmiccio@gmail.com, oleksandr@natalenko.name, 
	paolo.valente@linaro.org, syzkaller-bugs@googlegroups.com, tj@kernel.org, 
	yukuai@fygo.io
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    239844758791 Merge tag 'watchdog-for-v7.4-rc7' of git://gi..
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=11f35d6d580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=d4caaca205c5490b
dashboard link: https://syzkaller.appspot.com/bug?extid=1aa50774379f0420d8f9
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-23984475.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/3db534752eae/vmlinux-23984475.xz
kernel image: https://storage.googleapis.com/syzbot-assets/ff1099c8da19/bzImage-23984475.xz

The issue was bisected by AI to:

commit 24bfd19bb7890255693ee5cb6dc100d8d215d00b
Author: Paolo Valente <paolo.valente@linaro.org>
Date:   Mon Nov 13 06:34:09 2017 +0000

    block, bfq: update blkio stats outside the scheduler lock

reasoning:      https://syzkaller.appspot.com/ai_job?id=356dd2e5-0c7b-4dc9-a997-d0a16110ab08

AI-generated root cause summary:
In `bfq_insert_request()`, `bfqd->lock` is released before calling
`bfq_update_insert_stats()`, leaving the request `rq` visible for immediate
dispatch and completion while `bfq_update_insert_stats()` subsequently
dereferences `bfqq` without holding `bfqd->lock` or a dedicated reference to
`bfqq`. Concurrently, `blk_mq_submit_bio()` transfers its sole `q_usage_counter`
reference to `rq` before calling `blk_mq_insert_request()`, so as soon as
another CPU dispatches, completes, and frees `rq` (`__blk_mq_free_request()` ->
`blk_queue_exit()`), `q->q_usage_counter` can drop to zero while the submitting
task is still inside `bfq_insert_request()`. This allows a concurrent
`elv_iosched_store()` -> `elevator_change()` -> `blk_mq_freeze_queue()` to
complete and execute `elevator_exit()` -> `bfq_exit_queue()`, which drops the
remaining `bic` and async group references and frees `bfqq` before
`bfq_update_insert_stats()` calls `bfqq_group(bfqq)`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=1aa50774379f0420d8f9

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+1aa50774379f0420d8f9@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 24bfd19bb789 ("block, bfq: update blkio stats outside the scheduler lock")

==================================================================
BUG: KASAN: slab-use-after-free in bfqq_group+0x38/0xa0 block/bfq-cgroup.c:324
Read of size 8 at addr ffff8880358feea8 by task syz.0.0/5365

CPU: 0 UID: 0 PID: 5365 Comm: syz.0.0 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 bfqq_group+0x38/0xa0 block/bfq-cgroup.c:324
 bfq_update_insert_stats block/bfq-iosched.c:6223 [inline]
 bfq_insert_request block/bfq-iosched.c:6289 [inline]
 bfq_insert_requests+0x3b80/0x50c0 block/bfq-iosched.c:6302
 blk_mq_insert_request+0x77d/0x9a0 block/blk-mq.c:2663
 blk_mq_submit_bio+0x2152/0x2eb0 block/blk-mq.c:3239
 __submit_bio_noacct_mq block/blk-core.c:755 [inline]
 submit_bio_noacct_nocheck+0x2fe/0xb80 block/blk-core.c:789
 gfs2_log_submit_write+0x7e/0xb0 fs/gfs2/lops.c:247
 __gfs2_log_flush+0xaed/0x1d90 fs/gfs2/log.c:1142
 gfs2_log_flush+0x34/0x50 fs/gfs2/log.c:1217
 gfs2_write_inode+0x1cd/0x360 fs/gfs2/super.c:450
 write_inode fs/fs-writeback.c:1629 [inline]
 __writeback_single_inode+0x69d/0x1220 fs/fs-writeback.c:1872
 writeback_single_inode+0x544/0xf70 fs/fs-writeback.c:1947
 sync_inode_metadata+0x122/0x1d0 fs/fs-writeback.c:3122
 gfs2_fsync+0x1bd/0x350 fs/gfs2/file.c:769
 __gfs2_fallocate+0x1ad2/0x1e60 fs/gfs2/file.c:1375
 gfs2_fallocate+0x37f/0x4c0 fs/gfs2/file.c:1422
 vfs_fallocate+0x65a/0x7e0 fs/open.c:338
 ksys_fallocate fs/open.c:362 [inline]
 __do_sys_fallocate fs/open.c:367 [inline]
 __se_sys_fallocate fs/open.c:365 [inline]
 __x64_sys_fallocate+0xbf/0x110 fs/open.c:365
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fe26aba9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fe266f2efe8 EFLAGS: 00000246 ORIG_RAX: 000000000000011d
RAX: ffffffffffffffda RBX: 00007fe26ae36760 RCX: 00007fe26aba9c99
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000005
RBP: 00007fe26ac3b203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000001 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fe26ae367f8 R14: 00007fe26ae36760 R15: 00007ffc021b0a18
 </TASK>

Allocated by task 5365:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 unpoison_slab_object mm/kasan/common.c:354 [inline]
 __kasan_slab_alloc+0x6c/0x80 mm/kasan/common.c:380
 kasan_slab_alloc include/linux/kasan.h:257 [inline]
 slab_post_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5033 [inline]
 kmem_cache_alloc_node_noprof+0x34f/0x600 mm/slub.c:5105
 bfq_get_queue+0x29a/0x1160 block/bfq-iosched.c:5851
 __bfq_get_bfqq_handle_split+0x12a/0x490 block/bfq-iosched.c:6754
 bfq_get_bfqq_handle_split block/bfq-iosched.c:6862 [inline]
 bfq_init_rq block/bfq-iosched.c:6954 [inline]
 bfq_insert_request block/bfq-iosched.c:6252 [inline]
 bfq_insert_requests+0x671/0x50c0 block/bfq-iosched.c:6302
 blk_mq_insert_request+0x77d/0x9a0 block/blk-mq.c:2663
 blk_mq_submit_bio+0x2152/0x2eb0 block/blk-mq.c:3239
 __submit_bio_noacct_mq block/blk-core.c:755 [inline]
 submit_bio_noacct_nocheck+0x2fe/0xb80 block/blk-core.c:789
 gfs2_log_submit_write+0x7e/0xb0 fs/gfs2/lops.c:247
 __gfs2_log_flush+0xaed/0x1d90 fs/gfs2/log.c:1142
 gfs2_log_flush+0x34/0x50 fs/gfs2/log.c:1217
 gfs2_write_inode+0x1cd/0x360 fs/gfs2/super.c:450
 write_inode fs/fs-writeback.c:1629 [inline]
 __writeback_single_inode+0x69d/0x1220 fs/fs-writeback.c:1872
 writeback_single_inode+0x544/0xf70 fs/fs-writeback.c:1947
 sync_inode_metadata+0x122/0x1d0 fs/fs-writeback.c:3122
 gfs2_fsync+0x1bd/0x350 fs/gfs2/file.c:769
 __gfs2_fallocate+0x1ad2/0x1e60 fs/gfs2/file.c:1375
 gfs2_fallocate+0x37f/0x4c0 fs/gfs2/file.c:1422
 vfs_fallocate+0x65a/0x7e0 fs/open.c:338
 ksys_fallocate fs/open.c:362 [inline]
 __do_sys_fallocate fs/open.c:367 [inline]
 __se_sys_fallocate fs/open.c:365 [inline]
 __x64_sys_fallocate+0xbf/0x110 fs/open.c:365
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Freed by task 5363:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x70/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:239 [inline]
 slab_free_hook mm/slub.c:2780 [inline]
 slab_free mm/slub.c:6637 [inline]
 kmem_cache_free+0x184/0x660 mm/slub.c:6764
 bfq_put_queue+0x579/0x8b0 block/bfq-iosched.c:5408
 __bfq_put_async_bfqq+0x345/0x620 block/bfq-iosched.c:7085
 bfq_put_async_queues+0x14f/0x420 block/bfq-iosched.c:7103
 bfq_pd_offline+0x470/0xec0 block/bfq-cgroup.c:932
 blkcg_policy_teardown_pds+0x15b/0x320 block/blk-cgroup.c:1583
 blkcg_deactivate_policy+0x190/0x290 block/blk-cgroup.c:1739
 bfq_exit_queue+0x270/0x340 block/bfq-iosched.c:7165
 blk_mq_exit_sched+0x220/0x4a0 block/blk-mq-sched.c:706
 elevator_exit+0xa9/0xf0 block/elevator.c:161
 elevator_switch+0x245/0x7b0 block/elevator.c:580
 elevator_change+0x2fa/0x480 block/elevator.c:681
 elv_iosched_store+0x50e/0x630 block/elevator.c:831
 queue_attr_store+0x207/0x2b0 block/blk-sysfs.c:906
 kernfs_fop_write_iter+0x41f/0x610 fs/kernfs/file.c:351
 iter_file_splice_write+0x9f9/0x11c0 fs/splice.c:660
 do_splice_from fs/splice.c:863 [inline]
 direct_splice_actor+0x101/0x160 fs/splice.c:1114
 splice_direct_to_actor+0x57b/0xcb0 fs/splice.c:1023
 do_splice_direct_actor fs/splice.c:1157 [inline]
 do_splice_direct+0x195/0x290 fs/splice.c:1183
 do_sendfile+0x52e/0x7c0 fs/read_write.c:1351
 __do_sys_sendfile64 fs/read_write.c:1406 [inline]
 __se_sys_sendfile64+0xdf/0x1a0 fs/read_write.c:1398
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff8880358fedc0
 which belongs to the cache bfq_queue of size 576
The buggy address is located 232 bytes inside of
 freed 576-byte region [ffff8880358fedc0, ffff8880358ff000)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffff8880358ff080 pfn:0x358fe
head: order:1 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0x4fff00000000240(workingset|head|node=1|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 04fff00000000240 ffff8880344a6b40 ffff8880344a7b88 ffff8880344a7b88
raw: ffff8880358ff080 00000002000b0006 00000000f5000000 0000000000000000
head: 04fff00000000240 ffff8880344a6b40 ffff8880344a7b88 ffff8880344a7b88
head: ffff8880358ff080 00000002000b0006 00000000f5000000 0000000000000000
head: 04fff00000000001 ffffffffffffff81 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000002
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 1, migratetype Unmovable, gfp_mask 0xd2800(GFP_NOWAIT|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 5365, tgid 5352 (syz.0.0), ts 88490711534
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0x1f9/0x250 mm/page_alloc.c:1873
 prep_new_page+0x22/0xb0 mm/page_alloc.c:1881
 get_page_from_freelist+0x22a1/0x22e0 mm/page_alloc.c:3963
 __alloc_frozen_pages_noprof+0x211/0x450 mm/page_alloc.c:5505
 alloc_slab_page mm/slub.c:3384 [inline]
 allocate_slab+0x7d/0x5e0 mm/slub.c:3499
 new_slab mm/slub.c:3550 [inline]
 refill_objects+0x2d5/0x350 mm/slub.c:7554
 refill_sheaf mm/slub.c:2917 [inline]
 __pcs_replace_empty_main+0x2c8/0x6c0 mm/slub.c:4811
 alloc_from_pcs mm/slub.c:4887 [inline]
 slab_alloc_node mm/slub.c:5021 [inline]
 kmem_cache_alloc_node_noprof+0x432/0x600 mm/slub.c:5105
 bfq_get_queue+0x29a/0x1160 block/bfq-iosched.c:5851
 __bfq_get_bfqq_handle_split+0x12a/0x490 block/bfq-iosched.c:6754
 bfq_get_bfqq_handle_split block/bfq-iosched.c:6862 [inline]
 bfq_init_rq block/bfq-iosched.c:6954 [inline]
 bfq_insert_request block/bfq-iosched.c:6252 [inline]
 bfq_insert_requests+0x671/0x50c0 block/bfq-iosched.c:6302
 blk_mq_insert_request+0x77d/0x9a0 block/blk-mq.c:2663
 blk_mq_submit_bio+0x2152/0x2eb0 block/blk-mq.c:3239
 __submit_bio_noacct_mq block/blk-core.c:755 [inline]
 submit_bio_noacct_nocheck+0x2fe/0xb80 block/blk-core.c:789
 gfs2_log_submit_write+0x7e/0xb0 fs/gfs2/lops.c:247
 __gfs2_log_flush+0xaed/0x1d90 fs/gfs2/log.c:1142
page last free pid 537 tgid 537 ts 87291474744 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1415 [inline]
 __free_frozen_pages+0xd1a/0xe10 mm/page_alloc.c:2971
 __slab_free+0x269/0x2c0 mm/slub.c:5926
 qlink_free mm/kasan/quarantine.c:163 [inline]
 qlist_free_all+0x99/0x100 mm/kasan/quarantine.c:179
 kasan_quarantine_reduce+0x148/0x160 mm/kasan/quarantine.c:286
 __kasan_slab_alloc+0x22/0x80 mm/kasan/common.c:364
 kasan_slab_alloc include/linux/kasan.h:257 [inline]
 slab_post_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5033 [inline]
 kmem_cache_alloc_node_noprof+0x34f/0x600 mm/slub.c:5105
 __alloc_skb+0x1db/0x7a0 net/core/skbuff.c:705
 alloc_skb include/linux/skbuff.h:1391 [inline]
 mld_newpack+0x165/0xcb0 net/ipv6/mcast.c:1816
 add_grhead net/ipv6/mcast.c:1927 [inline]
 add_grec+0x119f/0x19d0 net/ipv6/mcast.c:2066
 mld_send_initial_cr+0x288/0x550 net/ipv6/mcast.c:2311
 ipv6_mc_dad_complete+0x87/0x410 net/ipv6/mcast.c:2322
 addrconf_dad_completed+0x8af/0xe60 net/ipv6/addrconf.c:4404
 addrconf_dad_work+0xcf8/0x15c0 net/ipv6/addrconf.c:-1
 process_one_work kernel/workqueue.c:3512 [inline]
 process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3595
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3676
 kthread+0x38b/0x480 kernel/kthread.c:436

Memory state around the buggy address:
 ffff8880358fed80: fc fc fc fc fc fc fc fc fa fb fb fb fb fb fb fb
 ffff8880358fee00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>ffff8880358fee80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                  ^
 ffff8880358fef00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff8880358fef80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
==================================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
