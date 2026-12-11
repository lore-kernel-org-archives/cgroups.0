Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972770;
	b=udvMpXopuWRHiSR5Z/cU3nlTpzaNG4yZRHkj/0f/MH3xmT8IYe9nlAJpsPzwzSlAYnPJ
	 JaxSbJiLb9MCwNsb/+5MDyEbOfW66v2AhYDaHtzqYaSwplfiqLBetL3KGJbR0OmaQu/dG
	 hTeKm7oyJyLdtCwK/8gFMtIrM6pFbuzSCFxka33Sd47VFrDfckN6Egb0FABhIeBBIUtuP
	 n4RZ7VBs0C+Asf2qMAn+4ufUOQmcowNVYvBJbxoCxxDOMnjW0jRczcEgkh7T32AsvOeZ2
	 V6vkh4qOzwX+g+GdRoAbYbaINKuhYUnmMi4EotEdWo/0KvPlIb6hxasooRVwEO2ZASw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972770;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VL6VqpeV/zy3vyMZPuHwml8MUqkYBzM05BCrVUylBDw=;
	b=la/bRSZBRpZdd+VhGDrlsIi9sZqOCqC76q3stxkbpcMhXd50z4MBFaF0muymnTnAcxqE
	 aTRax9skp1L/e3JHpGIWE4niQLSUHFAzgIyWJ2HOW6Bxb5Fvte91AOMklCMuhhoSwhY+U
	 BPTIl0fexdLXvW/b9nb8OnWXGUj06GvPSpP9o5XZ7SpB269cQv4Axcswvy/oFxQ3LbuNo
	 QrdWQr+uoTzyAhi4B4W77bmKs6XdvxEaOopu5jA28QVBr+OlIcQvcw+QF/zvrPjwbdywX
	 awuFRaxNay9saiyNhYEVOhpQB1IIAaRosY8DY7xWAPEJzIsXqBikhqMaW/dlhuOvNkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sjo1LyIt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510A160A261A;
	Fri, 11 Dec 2026 07:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sjo1LyIt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972770;
	b=NcWaqpi4/dIbN4KP2GaFwOpyL7iSwjDwwK7KWJlcr/EkVvpq25oeozwkAhi8kQCEVM+7
	 SChGSlxcxfycU3bxhEmCPj8PzToBvbx/Wb1xfSbOcMATq1UUSunbTsDzx1XORBqWNUWdW
	 9w4en8wn3nwKLb8P5Bo22eIvIm6iG/yy3VaAShGUUrAFdn+1wajTN4+imxvzx2+NQjMPk
	 zeHCpC7ZkDTet6QmWbrXEvVd917DUZ9O8rh2IRtX4L51L2WFVT5nPJfHU4Kw8Jp4GHypg
	 YXVH63z0jSclh5vgQd7D36fR0MlHV3cIVD1SnB1A5NYFoISGA8cG+xj7HCiZGnBONhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972770;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VL6VqpeV/zy3vyMZPuHwml8MUqkYBzM05BCrVUylBDw=;
	b=1YLcH9+Hb5doLijJbktOfjgOAyVhxe6EcmV6pBOn6msDujaPNu23JZ/wl67PnrudnHw3
	 PqPTD87Qa4AmuinZOCmL5TGatR16nS3SDn1iQdQBzzTaP098V+ODT8wK5muTceiTjiVhF
	 OJLLMoLfQqaKt8qHNP0x3HNUJEOj7WPKXd0cb5Mn2FO1EFUKpA/CC4svNpiEfu3CIAg62
	 bYRcaSvxC8NulyuvEvcck41YZjNTYRnAuk9ZYVMrwjIICaMFI7qhq1D+Pbyaas6V8MJhH
	 DIfInhYwIPg1ZPqwKf7SH5wfERniQMKDFsDCysQESsQo/0C9tfQJvIbii57BseECzyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 443781F0093B;
	Fri, 11 Dec 2026 07:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972770;
	bh=VL6VqpeV/zy3vyMZPuHwml8MUqkYBzM05BCrVUylBDw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Sjo1LyIttpwn1f0FHMT1spglVTlLTq36vj5aw5PPRplpoL2L2JlPDALCPIqBW36ck
	 kaGAFcS3tcpA7Z4hOt8R4WbRYn34s1Nn21d2IiSrQZdQ+kJREPliqHXwH4Xbx+siPf
	 zy5Di3fuyx/+wVhzmXD++rUUx1SjBDy6uYmGk0xDMoWTvx+bnwkQKtlPKKaA6ymrnd
	 KiawqkvX+v1s9EWzoLy8i8CWynNiy+UXnVadE+F2ygP9FFGXrjQVUVT/hOetckpJSm
	 XUT/V91C1qDrAoMh/pSiILRQ+td6Gs1hoO2V25Ntyjr+zRZuH6Rp59vMLAa3W4SQqy
	 OgVMWArmD41sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68B4B52693;
	Fri, 11 Dec 2026 07:05:31 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:05:35 -0500
Subject: [PATCH v7 49/65] mm/vmscan: keep kswapd's MGLRU OOM kill on common
 nodes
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
Message-Id: <20261211-private-numa-nodes-v7-49-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972717; l=1491;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=9b8o+dUo8zVRQemvojlJpCebCkfD6z5CJ/jvi0SUf7k=;
 b=I1pbT0voxKEXCOsxCnha3bs+XZYBa46vlRDl/cLWWr3NFHywadcoLHunWErREedE2zvyxpGh8
 Pc7m9OR1+NmA8aPDv6SE4Q+aN3/umFARwO4A9/TaNPBcV/d6fUQ8HEw
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

Private nodes that permit reclaim are about to run kswapd.

With MGLRU and min_ttl_ms set, kswapd invokes the OOM killer when every
generation on its node is younger than the TTL. Its oom_control names
no zonelist, nodemask or memcg, so the kill is global and the victim
need not hold any memory on the node.

Exhaustion of a private pool fails its own allocations instead. Gate
the OOM call on N_MEMORY_COMMON without changing aging, reclaim or
memcg OOM handling.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/vmscan.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 16e09b04e34f..86c9589fa08f 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4578,8 +4578,13 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 	 * The main goal is to OOM kill if every generation from all memcgs is
 	 * younger than min_ttl. However, another possibility is all memcgs are
 	 * either too small or below min.
+	 *
+	 * The kill is global: the victim need not have any memory on this node.
+	 * A private node is a fixed pool whose exhaustion fails its own
+	 * allocations instead, so only a common node may OOM kill here.
 	 */
-	if (!reclaimable && mutex_trylock(&oom_lock)) {
+	if (!reclaimable && node_state(pgdat->node_id, N_MEMORY_COMMON) &&
+	    mutex_trylock(&oom_lock)) {
 		struct oom_control oc = {
 			.gfp_mask = sc->gfp_mask,
 		};

-- 
2.56.1


