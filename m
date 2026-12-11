Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972770;
	b=iiIMLHRIuqVmNN6tp5dF6dAcSFh89uc4jQZWhRw0ouleY50a652kY8JUbld1P5EAHvxP
	 7PsjOAUK2iMPrBLHz0DANUyReOYkWkos3THuTh05hmvz84/wQPtQ6ZulDoI/nSyAJmvdy
	 VzS4OEuOxPULRHCXQ6S2DnpJqwXJ6Pg5K9OyQgxP1KTut9UCXkY3jM2CdGpThSFFpH1l1
	 U4uwZASytGsZGLIGLEHh2GRYB1wHD7+qvMZeVzsQNMhfRRbLE5cZThF8wpT9CCsnFZmlN
	 EJx2E3xkrsVnc4xpOM5WI7fimsY+ntiHlRTuKqfzQMBWOpTrbmWwrwIIE34BaVXu7Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972770;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5Q4/FwTv9NbZ8bbFc2509tJm1Vt0L5UX6yZ3MxqxGgw=;
	b=S1YihWm8APu+ixoqFui4+Vkdvgb15SHqvAYprBBM6I99DwYsBrUIjN00j9a00SFrihKV
	 rYxv6oKmbbqR0EJKn6jn5lWqfLHfYpIRMdWVxKzMeyNSBicToe1q0z5Uwxjw4Lsqz7V2v
	 IExpTTiaA9fUzA8Gt/ejyiEg7kNUAWdjdL/oUVN+GFZF88CQnc4A5Cpydne8qK3YDubAJ
	 SUT3ggQsJ/Cx1yP97BL6HzQ5VgnRtncdDAHgO7gtd+y4IT/f13kJwSkPWmLgXqOYx6Uq7
	 nM7m9DKyJYpW71wAEaR1Y10NXaZLkzkpayyU8GrRIt4ONww3SHMJjVOdlh3iQ74r5yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNyKbuO7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9E66073434;
	Fri, 11 Dec 2026 07:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNyKbuO7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972770;
	b=qmpzv+O25+PKYxU2B7SMinaxsYMvy0JOV+PT+2ZbSzVNuTP3K68fILfoHCrlHTTZCcse
	 AmuLYw4KB+HKsgWk9JtMoXetALLVsS8rE/6ofFj+tgJ/Zn1IjS0fgeZ5vRGgQnYLHaxbr
	 ynJ+FjG+Q1V33xqICnQMetZkJUJNJ/Mu/2mgHJZNALyOcdImGpX8kqG86ouJ6KDtPV5wY
	 P7m/PVnkt30FvoVAA7rj/fRUq5sxlqiuU5lwk1D778kXfaa4Xzmi86vWCCGEMc5X4HuJz
	 QVjlAdSSunNiPdYEzJ3iyh9gkTC2o0iUDS1HeA6mgYQmtIloGeBCY+f5S5sWO4tE0ow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972770;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5Q4/FwTv9NbZ8bbFc2509tJm1Vt0L5UX6yZ3MxqxGgw=;
	b=sKSTI+xRyx1WmtT5TpojI4DR9YCS39MaJhjloTHqbPVbGhFK5q/wEFAc3VpLw2lQYAXf
	 N6otdD/SVAZjkBdrFJPWMo5e05+FuXofLbenkg777GP586oTrdnP+7LCBWH/CSH8ToCpc
	 lqBcr+L3fucn4ckmrsf1Yn26hKsV49uNltWBAxgE6bq1xMs4jajaypUuHDIS6SBImgaLu
	 iICps9F+Lt5NaVt6yEHyoG5V6wE38YBtL2R4GFBFdFSnMi/+p42LFULBdTWMDSIuL9Ufu
	 G6P7BY74ZDO+KOaisQoQ+AVsjlx7o96IcbaDrzTBblVpPQWjDE2tbB3ugqug61tMhcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1F3901F02EF4;
	Fri, 11 Dec 2026 07:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972770;
	bh=5Q4/FwTv9NbZ8bbFc2509tJm1Vt0L5UX6yZ3MxqxGgw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gNyKbuO7INTXXEKz0X3Vsbfq5xZ0il6Sat/XOwBLS65QoZj8ypNBLIiFHsitVLkVu
	 0zujAVVh3KA5JY+BxpAXE+CrtNmZrzXOujO8gWQnblXLcbPWt4Xd3QOoWKHXJ+5sPp
	 Kk0lDy8ltP+P85RKvgXmnUf/vyXxgykD8rutdP9mQmxyGvXx+g1BdIBMj24em7mARh
	 Lw/cdFX9cXoj0cSNjY+ldWbgoRYhKi4XKqKXq49bPnmmfrtFpishCW6fs+hU0vEdSx
	 YRtPsHsel5P1FC6EdhuPg+y5XDYXXXhzb/9vn6aQJwrGKUSUWFjYp+AcgEFFgctqNG
	 kH0MMp6s5BhYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 38E1C5265B;
	Fri, 11 Dec 2026 07:05:28 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:20 -0500
Subject: [PATCH v7 34/65] cgroup/cpuset: ignore private nodes when matching
 OOM victims
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-private-numa-nodes-v7-34-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
In-Reply-To: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
To: Yury Norov <yury.norov@gmail.com>, 
 Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Oscar Salvador <osalvador@suse.de>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Harry Yoo <harry@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Kees Cook <kees@kernel.org>, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 David Rientjes <rientjes@google.com>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
 Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
 Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Waiman Long <longman@redhat.com>, Ridong Chen <ridong.chen@linux.dev>, 
 Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Dave Chinner <david@fromorbit.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
 driver-core@lists.linux.dev, damon@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 cgroups@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=1788;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=WvbPhPpxh/knco+GCKJ/ZD7w+ZouUOw803/b0znDQ40=;
 b=kRZ36Q8fZckqkDID6Yu0Ux5EgdIhtWwGJGNACLkklleZjHh6T2XZCSKVDh+caDo/2G4ytUYa4
 c3aWcPA1qsgAPGtui7MMuR7CO2AupMJy3UZvYoHU8+yp4eUZVSzKatK
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

When the OOM killer matches tasks by cpuset, it looks for a victim
whose mems_allowed intersects the allocating task's mems_allowed. This
assumes a shared node means shared ordinary memory.

Private nodes break that assumption. If two cpusets partition common
memory but both allow a private node, an OOM in one could kill tasks in
the other and free nothing the allocating task can use.

Initially, private memory allocations will never invoke the OOM killer,
so only common memory pressure reaches this check.

Leave private nodes out of the intersection.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/cgroup/cpuset.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 8be1a555d16b..8811ded41f49 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -4647,15 +4647,18 @@ int cpuset_mem_spread_node(void)
  * @tsk2: pointer to task_struct of some other task.
  *
  * Description: Return true if @tsk1's mems_allowed intersects the
- * mems_allowed of @tsk2.  Used by the OOM killer to determine if
- * one of the task's memory usage might impact the memory available
- * to the other.
+ * mems_allowed of @tsk2 on common memory nodes.  Used by the OOM
+ * killer to determine if one of the task's memory usage might impact the
+ * memory available to the other.
  **/
 
 int cpuset_mems_allowed_intersects(const struct task_struct *tsk1,
 				   const struct task_struct *tsk2)
 {
-	return nodes_intersects(tsk1->mems_allowed, tsk2->mems_allowed);
+	nodemask_t shared;
+
+	nodes_and(shared, tsk1->mems_allowed, tsk2->mems_allowed);
+	return nodes_intersects(shared, node_states[N_MEMORY_COMMON]);
 }
 
 /**

-- 
2.56.1


