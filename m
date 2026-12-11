Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972735;
	b=awmhtWwQzSdVlJNYl+T5wea9ZOror9XggZ+BPR3ybCBqGxKGcpFE7M2iXzSAjGEZtlas
	 Eh51ZjZlNMArRo9gc7DONoVg8eqnIRgGZYRIVfQx6LyHZW3J1qf+407s7Zk6V4EeBJdtb
	 Q/y/6/p6RcmNv/Ioz1rlFroKf1D3CFMF1lBpCvqylmx1dN8G8Y4sbVhuVCWwSkz+Unu8Q
	 4Ef+hVVNqb6LCtZjOafuRoELj3Jb6vdpx2GaFWbDsEYG93bwJ62Cy2k9mQwiUpDNYpR6y
	 Oqxe1AOmeJRplz62HZaY/5kcds+pMWGoLFkiUKFU3oKZ84kcEYz6yzBj++zKFdhgV2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972735;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TixRIcK0v0BKLPvahDy32WsREF0C1yV5bFh8uaLwf6A=;
	b=KJqKbHk2y/a4MJRbesBJHD/sqqvbdLzF1Shuvu+ZzP/0Dq72mMrcR4iNZ7NCiM5fPjwo
	 jXL+ZAvCGt+cBGV6UgblStFemltQDLindSJnvYFu42+q6z1CsXNs39ruvMmIuSYs5Zp+g
	 EoV7GpQJhXYfls+3MdAnlqMI5lJj0cNClinyWB5VHP16PtX+VnpYV23C6c3i4/MTQKpOe
	 iHSIubqofmxqxlBwdeuhlb9uRXpvxUcCZ34IFTEmtjWOv5bD6XQEW0N1cvdKjd4IA82xf
	 0kfb9m53kj3l9byU+3hi+ue81SubDLq1MiIjoscZpO9fjP5mMRZ+ZAgPz4pskS0FC7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5xiQHEv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B98960A2605;
	Fri, 11 Dec 2026 07:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5xiQHEv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796972734;
	b=Yk4E/Vy/dLWCQOvqERnLPpH8iWA6D+E9rpTFYR4jmQ/emhKcW3F15fI3b+84F1jfunp0
	 ylWr/5m7bMqaQ+iRai87nE641xf//UEUf92GCd6qSIbAIKqlYDNk+3+O+/D2Fe6tdNvs5
	 3Z2U2foUHf8W7eo+69W5QvDbp8SyRPHvSirojq8WmIxW2aDR1vwZc+ThiTyvzTCDy+FZx
	 NzvxLyVHQCCWffBBDaiTVvnisv1HuS4yghcNvQRm6+zJ1H8a2r5/ev0k+NUoiH3aq+PDs
	 KD3ffUtWYhjCkJaIV93EEVsocUiV7mz+DLgcnmUKjPq3cOX7CL/Gvc7S5vmLPJchRVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796972734;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TixRIcK0v0BKLPvahDy32WsREF0C1yV5bFh8uaLwf6A=;
	b=JYIJ34Z0TcnOwsNrrropm2QYMVbL9/52RIBETIupC9dX9zgRyPg4i7fdRT1Lzoh8eguc
	 T6PNpC5UTlEMMzi6MPbWo28GkLywwFZfTGInScyCzAQvN6py4IZrF96AmFT1bmiKwexOV
	 dCc/iX45/2lSdsoRN1tIqoC9hTlYW06rAQtCRA7+s/9Y34Y7Iocvqeys4p5gE/wE8Pisy
	 fsUB22dvkTujoBrer95E7wchjgoNZn5pC3ioUOxSqiUSOeuao8+vAilnW54ZV66ifOsyU
	 yUCLthj2uSfm60ErUdkKbtuqRbFwiMKerO1DKz7xOpxm7JSzi4CyJv5JZ8XvXu315HQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF0481F00AC7;
	Fri, 11 Dec 2026 07:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796972734;
	bh=TixRIcK0v0BKLPvahDy32WsREF0C1yV5bFh8uaLwf6A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F5xiQHEv4Y+rLNf0soc6iFkB5Gjdxbw7/XfM6onXnTrB+xayo6Dyb1S+aXuqb7T5F
	 6V4q57dyVgrlS5KvpOUo9AyyCSohMSKV1Wc7y4oPFT3LtVq1hw5MLa9qckm39asAIF
	 Y/+FfvN735mJ34rNkvSqjNWu9EEhHb0voBfASQ2oj3dlQg1bfyc3798BGPYgeWJrFI
	 MJlEYbz3acaVMHuHhtt8U1jvJuEKBIkLB1O0nEnMJDlPHrHh7BOmxL8Ig5pMCv+dKY
	 MAsT3mreQGY1jMBZDVa+3X8fp7XVJhDE1WT8/js/WQqGp4nc3a+G8YP3ggxiymTHZn
	 vPgeUS+BMn8XQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EE90A525FB;
	Fri, 11 Dec 2026 07:05:22 +0000 (UTC)
From: Gregory Price via B4 Relay <devnull+gourry.gourry.net@kernel.org>
Date: Fri, 11 Dec 2026 02:04:55 -0500
Subject: [PATCH v7 09/65] mm/damon: reject migration destinations outside
 common memory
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
Message-Id: <20261211-private-numa-nodes-v7-9-1be29f58c80f@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796972716; l=912;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=yC9XsvtNHjfZ2vcr6J/+jt57xpTh/yvc0ilnpp2BCZg=;
 b=UH87p6d4/77/HODE3ziSkRqGkGVDXya6SIzpTTwgLHIPf9qCKYueOxlzMqHJWl4KA3IQheJ9a
 yleZw3InMuaBZyML1zesvhUutm3jzP6YpS5DoRsm8x8scWuseOzG9r/
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=
X-Endpoint-Received: by B4 Relay for gourry@gourry.net/20261120 with
 auth_id=1586
X-Original-From: "Gregory Price (Meta)" <gourry@gourry.net>
Reply-To: gourry@gourry.net
Content-Transfer-Encoding: 7bit

From: "Gregory Price (Meta)" <gourry@gourry.net>

DAMOS migration actions move folios to a node the user picks. As with
move_pages(2), the destination should be general purpose memory.

Reject a destination outside N_MEMORY_COMMON, exactly the same as a
node without memory is rejected today.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/damon/ops-common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
index adbdba6dc6da..c20b69658a38 100644
--- a/mm/damon/ops-common.c
+++ b/mm/damon/ops-common.c
@@ -515,7 +515,7 @@ unsigned long damon_migrate_pages(struct list_head *folio_list, int target_nid)
 		return nr_migrated;
 
 	if (target_nid < 0 || target_nid >= MAX_NUMNODES ||
-			!node_state(target_nid, N_MEMORY)) {
+			!node_state(target_nid, N_MEMORY_COMMON)) {
 		damon_putback_folio_list(folio_list);
 		return nr_migrated;
 	}

-- 
2.56.1


