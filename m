Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660057;
	b=seb1jcbgAKYXAjoqdqevtc5XagoIbRHhIi+U6GHIh+5sESPEabgCn9gbkERa16SuCkrp
	 x+/LV0aZ2Br5KIlYwszFU13pXCpyc0S3It2QAj3X75leUWTIfi2baUcGnalEP+EHWKikM
	 wbytOxVwIgSYCPMigvuXtPe6QQ6781mi4SDd7cemb1IEFaqVoVUyfhjwSQItXp15OVEV/
	 +zgZkI31ePtI1YjdioN06QLDlOJP3vvdwxVpDHpGLjyHQEwFfG5wLKlu0B+yNdm0/pssv
	 L6otdPF896Sf1TZ97I3MSzBefb8Ud8tkMXPIuw8mLPlr4vgCVfmwRVC1ZQNo1Xaq9Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660057;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Ezu5CO4huVG0ZC4fEADYKoeU/uG0DVLFzMyx73InfXE=;
	b=JyHg14udsrbFhAHA7s59ORgYGsbmSnnNIZ294gstAXZiNjfIX7TE+QQrcj/eHiV8+fNL
	 fxyiEQwoW/FM/5A3Btdr7VnjK0sQlO3u8UIp3BkIQphFjLH3eUHNW0KIc/adc4KroKI4N
	 Ta/nHK5UenazO7BhAmrfvxPG1Mf5iFHURJ2hoa3YN2eXpm6C0VtewifqAX6jlHy4hiAc9
	 TF2FJS8/N/px/qw77PzwVIxN2etinQ8/N24oU+yfGK6XEBvTNnT1LN0AZYQW3qlOhEVm/
	 Gc7aUXJNE5v3Jr++tlEFLMrKwbUeOaNTA+HTSC4JVbuzQiCwo88DIqJcIFTnTamExoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0s8Dhtt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A27A606A31F;
	Wed, 30 Dec 2026 19:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0s8Dhtt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31EB61F000DA;
	Wed, 30 Dec 2026 19:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660056;
	bh=Ezu5CO4huVG0ZC4fEADYKoeU/uG0DVLFzMyx73InfXE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=n0s8DhttQRbqXImORj/w0d05j8SWJqZxdPsZHxsbGpxcuisBkE8Ea95xgX/nWeNC/
	 y6pkIeQe/0+3BvvYsEOfzUaw87RBHWguoYrcypX2+SbhmbzqtJHTVrVOjVRNDQynWH
	 r3lbX+dlR0eCOyebPbVs3AwfDR7zCF969uDyl+IWO9VUCenkfPdRL5pxC0ezaqROwS
	 m8vEL1TQ4h/8+N6+QzIqQL+eqPvnTkKHhcy2bErw2Wm9hg+4YMzStjiRZZHVogovhn
	 r8SZNNJ5IX5+6C7A3c8GsiRImHIFvL5lFnhFiLAFDjn4xgPOKulAvmv4ev6kwREVOR
	 8OQA6dmS8VeIw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:44 +0200
Subject: [PATCH 30/39] mm/memremap: don't export get_dev_pagemap() to
 modules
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
Message-Id: <20261230-mm-drop-unused-exports-v1-30-2b0dde337b57@kernel.org>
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

DAX was the last modular caller of get_dev_pagemap(). The calls were
removed in commit 586f61682816f ("dax: remove the pgmap sanity checks in
generic_fsdax_supported").

Remove EXPORT_SYMBOL_GPL(get_dev_pagemap).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/memremap.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/memremap.c b/mm/memremap.c
index 11d1746077c5a..f705b604d7cbb 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -411,7 +411,6 @@ struct dev_pagemap *get_dev_pagemap(unsigned long pfn)
 
 	return pgmap;
 }
-EXPORT_SYMBOL_GPL(get_dev_pagemap);
 
 /**
  * pfn_has_dev_pagemap() - does @pfn belong to a dev_pagemap, dead or alive

-- 
2.53.0

