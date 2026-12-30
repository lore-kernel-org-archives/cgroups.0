Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660024;
	b=Le1rN1szrJRBh0brEaf+CFplBt240LIdIfUy8uo6rlsFKd8/2t/7KV8964663/QhGpV2
	 +XgE3XBjRBQZ9hU2du+sxerUj50sSM1m3f72KF/mqG9kWZJ4kb7gJd1uOCKAtAPzRw283
	 cMm0YfxHJps4dXadeSc+kxkrfwpxGD8DCqS7REceuCWWChI01ha1f7B8iF7uwf9ghK8rl
	 AXWCQBTluUYuQ4eYlIBphucJiA7dzbRJg0hjvR8SliL2z0wG2Ne4dmZHu9GwlJnu2D2Cz
	 xNzciPmmNUTVBk49EQQSfG2Wz7UJ/3QHS79bK68A3Eigb/t6Un2eettFQqHFlgT/w3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660024;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=/tmxK2b0IlXCXIa8AoxMiQ68IHx1cAAmGnTtbmTbZHY=;
	b=sQzpOx9qZfDyHhKE/5zrj8nyq2gW3wtlJbH3B3SLmZGeqGhCT/A+OUOuKvEQnbKHKorj
	 0gw/dyBw4aeE/FUYM1glOBkOygxvq3NSqFcBP7LQPKBQQ20RPsskQfQEvgNy/dbKMzXtR
	 uqFq2Eqa1E4+73t+BEXH3hutkOAAabsamf8MZN2cIlhlOs7PeBnIjUsek2vc8kcPZYj5e
	 egOfMkXo6MIPCUr+3m9tYaAg2j7CiO1fXAqB2y8AOdeNbhcnEodIS6peaQKtseTNygdny
	 D8FSwPg+8/dwdXK9P503JdTsv+QpZQTFUiyO09SF6WwMpgS0PHOEJAXir2NvO5Jql/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=js9081UP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A85E606A31F;
	Wed, 30 Dec 2026 19:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=js9081UP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418E71F000DA;
	Wed, 30 Dec 2026 19:46:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660024;
	bh=/tmxK2b0IlXCXIa8AoxMiQ68IHx1cAAmGnTtbmTbZHY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=js9081UPmCNSNEbf44osn2cWVUCXXQi17VuhQzDb5PNH41fpqhAU9FQI4A2Xt8V3g
	 M20CIu/Q79/Z4egkcloowqHZpDX1gVm9rgu1odxjn7HIiUEJ8d15wfdlVFs9aJKN1S
	 c1WBYvrwBvo3Ul1+FFw3t+ktHkKFlZuYpAGXdlt9ALt16mGjtB4Il0dvdNmciBroul
	 /FCvzMUFQYa3tn7b028eBowxJMNkLoztV8SLx5UePVt0yp4/MP7MC/Nd4bZYxE2oIr
	 MPPMFLW71QwzZP4P4AskgyEH/+KnbI75RH+rNfRxQ99sNt12itJ6QTNLFBGYs3D8ly
	 QEHnG0lrqfKvQ==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:40 +0200
Subject: [PATCH 26/39] mm/memory_hotplug: don't export try_offline_node()
 to modules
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-26-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev

The ACPI processor driver was the last modular user of try_offline_node().
The call moved to the built-in ACPI core in commit ac212b6980d8d ("ACPI /
processor: Use common hotplug infrastructure").

Remove EXPORT_SYMBOL(try_offline_node).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/memory_hotplug.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index eee55e6ef52ef..08c527be66697 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -2256,7 +2256,6 @@ void try_offline_node(int nid)
 	node_set_offline(nid);
 	unregister_node(nid);
 }
-EXPORT_SYMBOL(try_offline_node);
 
 static int memory_blocks_have_altmaps(u64 start, u64 size)
 {

-- 
2.53.0

