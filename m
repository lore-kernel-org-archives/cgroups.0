Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298008;
	b=oT2BrmA2ixsXG+dxGuAPZdqd8+SF36b1Tq2n0EBoKoxob+A8FNvoJ4ruwtO40m48SZiH
	 v8klsxwvrtGQEVWWts0N9v/NaHRhKFnPQHamSBBDZnW0IGP6UctF8Taaqu+U92pTbOuK1
	 Dw+adiHL17QxhqdZq3swd+ckoteWMlcFsn/Wm5HPQHmY8LK9jP7uahp1kd05X2IureO4I
	 qX5tNye53RqUA2VRFEdzCCuJu0C2xfb+5GZPEL/1A8BOE5YpiPHPEZlD/KXPA0LxBnQDO
	 CCgRLz3n+qWmvpPIr13wfhO/l/ccJoBMtFWIt8fPnjIC4jpf1FSwyAJgNexF/+kXNbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298008;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NIaHN/raNe8gaHdkRaoMX3PIP3mFftt2N/75nvsCiBI=;
	b=D/gZQWXnHQkbQXCUekZiAc+S+GXqbiF8i1RZHBgdjPjzlNWpZ46Szh5tVmBHRAaEPaAU
	 xOLmMtRlQ9FQOvmBLUWzgbzoTDiY8PT8RsNvSPqI6ZMR/lfOWKG7JlaXZAmMHbEKsQsRR
	 Q0HeOapxWu8KCJ0izvxriI9XHqhp9kLRIClAnsADHjyfX8gl7p8bHPjsFIAFKA340N0cc
	 WrjkSkm0thuF1/ZGkS6/vePIklzfzKB3VzR2OB5T6UFfBX17hgCxEAmXVihxwYV0xiGyJ
	 6zX5Nz/AGV5Qu3xcmMscsQhXazsBmRIclLeYDoqKkJbTPUkymOuRsTooT66rbQU18Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t8IUhT75;
	arc=none smtp.remote-ip=91.218.175.124
Received: from mta0.migadu.com (out-124.mta0.migadu.com [91.218.175.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B850606A681
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 11:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B850606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=t8IUhT75
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Zm44x1fiMSwF3qzRVtIECe+IcN3V0rNCF5TUlAPAoMQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796298004; v=1; x=1796902804;
 b=t8IUhT75DYw2pXdad4lcrK6SuJg9v9q5znUk++Hkq4fCrJj4EVh4tfl9kzTlsGd92JJQfgqo
 gONCjm0aN5NcRHa9a/MeibBtBb79CnGKx+gc7MV8NBYh9Y1LBFVUvIEnbbn3AYRJVOi+fMBZcxZ
 UA3pWMADDKEtpmfCA3KjJXdc=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0c950e4e4666c455;
	Thu, 03 Dec 2026 11:40:02 +0000
X-Mizu-Trace-ID: 0c950e4e4666c455
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Christian Brauner <brauner@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Chengming Zhou <zhouchengming@bytedance.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Babu Moger <babu.moger@amd.com>,
	driver-core@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	stable@vger.kernel.org
Subject: [PATCH] kernfs: check the active count only before a node's first activation
Date: Thu,  3 Dec 2026 03:39:49 -0800
Message-ID: <20261203113949.1415267-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Writing 0 and then 1 to cgroup.pressure hides a cgroup's pressure files
and shows them again with kernfs_show(). If a PSI trigger is written to
one of these files at the same time, the show can hit this warning:

  WARNING: fs/kernfs/dir.c:1480 at kernfs_activate_one+0xe6/0xf0
  Call Trace:
   kernfs_show+0xa8/0xe0
   cgroup_pressure_write+0x17c/0x220
   cgroup_file_write+0x17f/0x440
   kernfs_fop_write_iter+0x20c/0x2d0

The trigger writer breaks its active protection in cgroup_kn_lock_live()
and waits for cgroup_mutex. The hide cannot wait for the writer, because
it holds cgroup_mutex. The writer then takes its reference back with
kernfs_unbreak_active_protection(), so the hidden node has one active
reference. If the show runs before the writer drops it,
kernfs_activate_one() warns. The count is still correct: the writer
drops the reference when it finishes.

Nothing can hold an active reference before a node's first activation,
so check the count only then, before the early return, which also
covers a node that is hidden at that point. resctrl can hit the same
warning since commit 2d77f9768850 ("fs/resctrl: Prevent deadlock and
use-after-free in info file handlers"): its info file handlers break
active protection on files it hides and shows. Commit 071d8e4c2a3b
("kernfs: Relax constraint in draining guard") relaxed the same check in
kernfs_should_drain_open_files().

Tested in a VM with commit 8996b7c8174a ("kernfs: recheck of->released
after acquiring the active reference") applied, which fixes a separate
crash in the same test. Six threads write PSI triggers while another
thread writes 0 and 1 to cgroup.pressure for 15 seconds. Without this
change the warning fired in all 8 runs, also when an unprivileged user
does all of it in a delegated cgroup. With it, there was no warning in
11 runs, though a debug counter showed the show still found the extra
reference. The kernfs and cgroup selftests pass.

Fixes: 783bd07d095b ("kernfs: Implement kernfs_show()")
Cc: stable@vger.kernel.org
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 fs/kernfs/dir.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index 4cb505242acb..970cc1cd58e4 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -1471,13 +1471,20 @@ static void kernfs_activate_one(struct kernfs_node *kn)
 {
 	lockdep_assert_held_write(&kernfs_root(kn)->kernfs_rwsem);
 
-	kn->flags |= KERNFS_ACTIVATED;
+	/*
+	 * Before the first activation nothing can hold an active reference,
+	 * even on a hidden node.  A node that kernfs_show() shows again can
+	 * still hold one, taken back by kernfs_unbreak_active_protection().
+	 */
+	if (!(kn->flags & KERNFS_ACTIVATED)) {
+		WARN_ON_ONCE(atomic_read(&kn->active) != KN_DEACTIVATED_BIAS);
+		kn->flags |= KERNFS_ACTIVATED;
+	}
 
 	if (kernfs_active(kn) || (kn->flags & (KERNFS_HIDDEN | KERNFS_REMOVING)))
 		return;
 
 	WARN_ON_ONCE(rcu_access_pointer(kn->__parent) && RB_EMPTY_NODE(&kn->rb));
-	WARN_ON_ONCE(atomic_read(&kn->active) != KN_DEACTIVATED_BIAS);
 
 	atomic_sub(KN_DEACTIVATED_BIAS, &kn->active);
 }
@@ -1710,8 +1717,10 @@ void kernfs_unbreak_active_protection(struct kernfs_node *kn)
 	 * finishes and this temporary bump can't break anything.  If @kn
 	 * is alive, nothing changes.  If @kn is being deactivated, the
 	 * soon-to-follow put will either finish deactivation or restore
-	 * deactivated state.  If @kn is already removed, the temporary
-	 * bump is guaranteed to be gone before @kn is released.
+	 * deactivated state.  If kernfs_show() hides and shows @kn again
+	 * before the put, the put still drops the bump.  If @kn is already
+	 * removed, the temporary bump is guaranteed to be gone before @kn
+	 * is released.
 	 */
 	atomic_inc(&kn->active);
 	if (kernfs_lockdep(kn))
-- 
2.53.1-Meta

