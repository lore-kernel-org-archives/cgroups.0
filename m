Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719564;
	b=hjNQO0rR9UHz+qi6+2dl7XyKsa9pJjODF+okzCugW7Hkxbe+OkflJj1ZqwBwJnKTBvHH
	 7TSzQPVdHBflHFIYOkOecl/tqEZQ1hGs2UFlZ5/BPL1rSMHDDhJleMuL4M9ZguVMHCndp
	 hefmP3ivwAfyQfTJ6+YUNZA08TCvcWyzH1Y6FO0Q1Ye5qF0EfbmM9K5AYLu0NUE5LNj8Y
	 sfC5eg4kzVeEdWmqj7E3EmRg0SJsiOhHf9S4h5I/sjY98HWtPqrR7nUkSLx6fYRrgEqZO
	 66eqi/QfvekX6IaLEePPTBW9GlFhZvT4cJbKdVJcvlDBGRoiFQB6x5VnCbelXV41YYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719564;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=H9PwbR8DOzgJYcLzKa5dVL/SJue88hEmexz9U2lQvrw=;
	b=l+C9h8O52iVlFdrwbbijmKSQwFL14c86Rr2Sy2Ha/Gd1gykgGm2FSRJGpcod0fbXi395
	 MCO/x37LVbDMDpaXSGmD8BBjy9rOyrMoFL+TLpLQiPJ4xBoz2EbAVsJx42Ypzc5hbJ5AU
	 /ilWg+qwqcgabHtLWblfGlxJgCBV+nWH2TE1JHHWGsgmQiLN453vMrpJX+iFNWO5JfLdN
	 Bd9JlxrV80Oftsu8VJ7Crhp0TBMgKScbVsTyJPy2NECqmEJywzsn2TN0pqISCcUvW+LZO
	 peQxfvYb5n9TEv16M+o0MYCVw61RC6AE1oX3CHp0aLcyGJ+IMpT9xmd+CcvFqRTD37Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F77D606A31D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 08:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F77D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4ab90cdf747so945752fac.1
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 00:46:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719562; x=1797324362;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H9PwbR8DOzgJYcLzKa5dVL/SJue88hEmexz9U2lQvrw=;
        b=ZZRXkVM7XITpn2SeAI44kC6pkDIi3K6xywcRvMwu/F2VIpfd/lsd1Mu0tZQEDoVxhh
         1Tt7AkxJkwsRHESo4ml7oQxcX+YKlFCAf9YmwLDXevEXrHzlGNa9WXY7E0AOpDFEo50J
         60R1oMkCF/FYMygxUo7fXUzemA4KFBBFJMwMOaed40UWCXTxRIqGGX7jLTXAwMi0dtfe
         I1kisa6fPfsM/HNc6URCVSIYmfZUT2FMiLzBNNLktCG+WDGUUNh8npo9l0eF4VWVlcad
         qzY5yT11PQm65PBplqn9YimUPJtr2SSOx4WFvMhPgl0K4Yglix5TBNwL8fCULYNNUoCY
         UCEQ==
X-Forwarded-Encrypted: i=1; AL+hErEiv8bhLLFwvueXrvm7bAi/BT698mnQVf7Y/zWo12o8dtgi/hd8/qv/p8+F0F8ph5pkrX5aDeAI@vger.kernel.org
X-Gm-Message-State: APuU4Z+MaFX8dpUV4N0s2QvY/ORA2wNZf3hrFoyyjz+xfT51AKCB1FM3
	SpCgLmPVGa4eyCvtvf3NlKbMruDHoeECTjmBx6U0kFeOhqOLqA12kxuzNPs6wAROSW06Vx+YKjX
	xJ0oGS9ys8TdDxesolNEgksZtoLu1mnebMVNEoWtOdQpwITlLHKYbt8VWdf8=
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:448b:b0:57e:989d:e941 with SMTP id
 5614622812f47-57f7ae41220mr2096661b6e.18.1796719562711; Tue, 08 Dec 2026
 00:46:02 -0800 (PST)
Date: Tue, 08 Dec 2026 00:46:02 -0800
In-Reply-To: <cover.1796132090.git.info@massivetech.ru>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b17c3ca.5bcce40b.3b9993.009d.GAE@google.com>
Subject: [syzbot ci] Re: fs: return ERR_PTR() from iget_locked() and friends
From: syzbot ci <syzbot+ci2f3c6065b9875b66@syzkaller.appspotmail.com>
To: adilger.kernel@dilger.ca, agruenba@redhat.com, al@alarsen.net, 
	alison.schofield@intel.com, almaz.alexandrovich@paragon-software.com, 
	amarkuze@redhat.com, amir73il@gmail.com, anna@kernel.org, 
	anton.ivanov@cambridgegreys.com, asmadeus@codewreck.org, 
	bharathsm@microsoft.com, brauner@kernel.org, ceph-devel@vger.kernel.org, 
	cgroups@vger.kernel.org, chao@kernel.org, chengzhihao1@huawei.com, 
	coda@cs.cmu.edu, codalist@coda.cs.cmu.edu, code@tyhicks.com, corbet@lwn.net, 
	dave.jiang@intel.com, devel@lists.orangefs.org, dhavale@google.com, 
	dhowells@redhat.com, djbw@kernel.org, dlemoal@kernel.org, 
	driver-core@lists.linux.dev, dsterba@suse.com, dwmw2@infradead.org, 
	ecryptfs@vger.kernel.org, ericvh@kernel.org, frank.li@vivo.com, 
	fuse-devel@lists.linux.dev, gfs2@lists.linux.dev, 
	glaubitz@physik.fu-berlin.de, gregkh@linuxfoundation.org, guochunhai@vivo.com, 
	hannes@cmpxchg.org, heming.zhao@suse.com, hongbohbli@tencent.com, 
	hubcap@omnibond.com, hyc.lee@gmail.com, idryomov@gmail.com, 
	info@massivetech.ru, jack@suse.cz, jaegeuk@kernel.org, jaharkes@cs.cmu.edu, 
	jefflexu@163.com, jfs-discussion@lists.sourceforge.net, jkoolstra@xs4all.nl
Cc: syzbot@lists.linux.dev, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

syzbot ci has tested the following series

[v1] fs: return ERR_PTR() from iget_locked() and friends
https://lore.kernel.org/all/cover.1796132090.git.info@massivetech.ru
* [PATCH 1/3] fuse: return ERR_PTR() from fuse_iget()
* [PATCH 2/3] hfs: return ERR_PTR() from hfs_iget()
* [PATCH 3/3] fs: return ERR_PTR() from iget_locked() and friends

and found the following issue:
general protection fault in fuse_fill_super_common

Full report is available here:
https://ci.syzbot.org/series/ec83714d-a265-4f5b-9208-95c48615c79f

***

general protection fault in fuse_fill_super_common

tree:      linux-next
URL:       https://kernel.googlesource.com/pub/scm/linux/kernel/git/next/linux-next
base:      29beb21c21ada7207692b2d69fc58dcd15dab6e9
arch:      amd64
compiler:  Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
config:    https://ci.syzbot.org/builds/1cb576ac-6670-493a-afe5-2bdb2200d703/config
syz repro: https://ci.syzbot.org/findings/b98303b3-4ccd-41a3-95ca-e9db7d5fb476/syz_repro

RBP: 00007f4ce903a18b R08: 0000200000000380 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f4ce9236038 R14: 00007f4ce9235fa0 R15: 00007fff90ed6868
 </TASK>
Oops: general protection fault, probably for non-canonical address 0xdffffc0000000087: 0000 [#1] SMP KASAN PTI
KASAN: null-ptr-deref in range [0x0000000000000438-0x000000000000043f]
CPU: 1 UID: 0 PID: 5989 Comm: syz.0.54 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.2-debian-1.16.2-1 04/01/2014
RIP: 0010:fuse_get_root_inode fs/fuse/inode.c:1120 [inline]
RIP: 0010:fuse_fill_super_common+0xae4/0x11c0 fs/fuse/inode.c:1900
Code: 4c 89 f9 45 31 c0 45 31 c9 6a 00 e8 96 9d ff ff 48 83 c4 08 48 89 c3 48 85 c0 74 5b 48 8d bb 48 04 00 00 48 89 f8 48 c1 e8 03 <42> 80 3c 20 00 74 05 e8 80 fc cd fe 48 ff 8b 48 04 00 00 48 b8 f8
RSP: 0018:ffffc9000397fa80 EFLAGS: 00010207
RAX: 0000000000000087 RBX: fffffffffffffff4 RCX: 0000000000000000
RDX: 0000000000000006 RSI: ffffffff8e8d2a8a RDI: 000000000000043c
RBP: ffffc9000397fbd8 R08: ffffffff91dfbbbf R09: 1ffffffff23bf777
R10: dffffc0000000000 R11: fffffbfff23bf778 R12: dffffc0000000000
R13: 1ffff1102cf7789d R14: 1ffff9200072ff5c R15: ffffc9000397fb00
FS:  00007f4ce9ed66c0(0000) GS:ffff8882a756a000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000200000001000 CR3: 00000001af30e000 CR4: 00000000000006f0
Call Trace:
 <TASK>
 fuse_fill_super+0x98/0x120 fs/fuse/inode.c:1952
 get_tree_super fs/super.c:1548 [inline]
 get_tree_nodev+0xbe/0x150 fs/super.c:1568
 fuse_get_tree+0x29d/0x3b0 fs/fuse/inode.c:2025
 vfs_get_tree+0x92/0x2a0 fs/super.c:2171
 fc_mount fs/namespace.c:1300 [inline]
 do_new_mount_fc fs/namespace.c:4067 [inline]
 do_new_mount+0x325/0xb00 fs/namespace.c:4143
 do_mount fs/namespace.c:4507 [inline]
 __do_sys_mount fs/namespace.c:4734 [inline]
 __se_sys_mount+0x31d/0x420 fs/namespace.c:4711
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f4ce8fa9b59
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007f4ce9ed6028 EFLAGS: 00000246 ORIG_RAX: 00000000000000a5
RAX: ffffffffffffffda RBX: 00007f4ce9235fa0 RCX: 00007f4ce8fa9b59
RDX: 0000200000000340 RSI: 0000200000000300 RDI: 0000000000000000
RBP: 00007f4ce903a18b R08: 0000200000000380 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007f4ce9236038 R14: 00007f4ce9235fa0 R15: 00007fff90ed6868
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:fuse_get_root_inode fs/fuse/inode.c:1120 [inline]
RIP: 0010:fuse_fill_super_common+0xae4/0x11c0 fs/fuse/inode.c:1900
Code: 4c 89 f9 45 31 c0 45 31 c9 6a 00 e8 96 9d ff ff 48 83 c4 08 48 89 c3 48 85 c0 74 5b 48 8d bb 48 04 00 00 48 89 f8 48 c1 e8 03 <42> 80 3c 20 00 74 05 e8 80 fc cd fe 48 ff 8b 48 04 00 00 48 b8 f8
RSP: 0018:ffffc9000397fa80 EFLAGS: 00010207
RAX: 0000000000000087 RBX: fffffffffffffff4 RCX: 0000000000000000
RDX: 0000000000000006 RSI: ffffffff8e8d2a8a RDI: 000000000000043c
RBP: ffffc9000397fbd8 R08: ffffffff91dfbbbf R09: 1ffffffff23bf777
R10: dffffc0000000000 R11: fffffbfff23bf778 R12: dffffc0000000000
R13: 1ffff1102cf7789d R14: 1ffff9200072ff5c R15: ffffc9000397fb00
FS:  00007f4ce9ed66c0(0000) GS:ffff8882a756a000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f852e1193b0 CR3: 00000001af30e000 CR4: 00000000000006f0
----------------
Code disassembly (best guess):
   0:	4c 89 f9             	mov    %r15,%rcx
   3:	45 31 c0             	xor    %r8d,%r8d
   6:	45 31 c9             	xor    %r9d,%r9d
   9:	6a 00                	push   $0x0
   b:	e8 96 9d ff ff       	call   0xffff9da6
  10:	48 83 c4 08          	add    $0x8,%rsp
  14:	48 89 c3             	mov    %rax,%rbx
  17:	48 85 c0             	test   %rax,%rax
  1a:	74 5b                	je     0x77
  1c:	48 8d bb 48 04 00 00 	lea    0x448(%rbx),%rdi
  23:	48 89 f8             	mov    %rdi,%rax
  26:	48 c1 e8 03          	shr    $0x3,%rax
* 2a:	42 80 3c 20 00       	cmpb   $0x0,(%rax,%r12,1) <-- trapping instruction
  2f:	74 05                	je     0x36
  31:	e8 80 fc cd fe       	call   0xfecdfcb6
  36:	48 ff 8b 48 04 00 00 	decq   0x448(%rbx)
  3d:	48                   	rex.W
  3e:	b8                   	.byte 0xb8
  3f:	f8                   	clc


***

If these findings have caused you to resend the series or submit a
separate fix, please add the following tag to your commit message:
  Tested-by: syzbot@syzkaller.appspotmail.com

---
This report is generated by a bot. It may contain errors.
syzbot ci engineers can be reached at syzkaller@googlegroups.com.
