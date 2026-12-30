Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660098;
	b=yh00+R909XD2KYA8xy0rXxpvtAHAbsd9FLP2p1lOcRmj2VhNghxfWOJVx97cytGZbNcV
	 XTurp9SmcIYRc8XcVtjJL8tLTAyteYEq7jE4nB6p2C6Ktn5eo1c29P1PfZfGK4dtnhhLY
	 4qM9yvxJCh2d4vRiTB1K7VQC/447KzqpSnta9tDTOOjlpCRi7OHcyGkFV4GDjywfnS9MA
	 H2QW3Rr2QS7lyG1z5JHLnMsn2n/Jkb0oQLM5naYwAQl8cQMo9joMsPf0R95l2YFnbHF+9
	 P06KxohQYgVWHBJRdLIVnxZNJ7eZN7Vd4dC+fqcmPIhDKh5OlLZcCMk0aoUz8tLCD1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660098;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=Nmd1b1YoKjgxDMPMtAyLQjb2cM81EtiLMqoiUTxqmVs=;
	b=XuEyta3r++HhnxmRMOa2PDNauGEPfrwm2dVB9YNFsg2KTSCbPjmMIreOj6qqRfvYQgGz
	 D1WAk/lhSaf4ZYAKo0sdZRFSeqLTvsVPq96zNLI3ZL+RIre3mbC8Q+2cee6FpHGCn5FM4
	 6JmQGWTpw6Wc8sPPd1A9em8GBSyevGqz71IVzZYLjKHHgTcC8/B1pJfrBGH+5xFPajPxi
	 aMNsBT51HdE89aXdER6lU/ZlRVf3mLcSPkm4gW1RTf7ce4yXC7Xcdr5oj84euWfe/mCss
	 Bkzjdk9gfeeJwy7N3nIBizN72eAQ0yibJdgTv9dGxKLI9cvVFl3p4Yr62lDNC86RKxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmFBzwGK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7690E606A31F;
	Wed, 30 Dec 2026 19:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmFBzwGK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0881F000DE;
	Wed, 30 Dec 2026 19:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660098;
	bh=Nmd1b1YoKjgxDMPMtAyLQjb2cM81EtiLMqoiUTxqmVs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FmFBzwGKDENzI+2Ka0fN+00yVKySUD2JuYQhVRLQObwm/QDjLFI0PObMnzNb9awbV
	 O1clHfCOHwfSLHaCng2Ea1GRySaQDAS6//eZAM5+ZXQUWtYKcXGMOL3xOYtH5mGVpw
	 /0yN5eGyH+Pq9/HC3dU1wreW8pKT5pg6eWkzHIT0iM2ptgJyBosCkQW7aHpWcPTCIZ
	 g8zvtWih7wYfy1UmJwF+liG3NKTFP+g+PJfzMRQWGcn4J5al71Q4426WB8Yxvp1xZo
	 453hVzeQnTlPBeqNtA4I6vTwmtctgQO4xoodsnb4MCZIn23Y1dsoNAomHwPR7ssZVH
	 Td1vjjPOu3WVg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:49 +0200
Subject: [PATCH 35/39] mm/util: don't export copy_remote_vm_str() to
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
Message-Id: <20261230-mm-drop-unused-exports-v1-35-2b0dde337b57@kernel.org>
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

No in-tree module has ever used copy_remote_vm_str().

Remove EXPORT_SYMBOL_GPL(copy_remote_vm_str).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/util.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/util.c b/mm/util.c
index 5e40f83966c69..009d8ff85b1b7 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1130,7 +1130,6 @@ int copy_remote_vm_str(struct task_struct *tsk, unsigned long addr,
 
 	return ret;
 }
-EXPORT_SYMBOL_GPL(copy_remote_vm_str);
 
 int __weak memcmp_pages(struct page *page1, struct page *page2)
 {

-- 
2.53.0

