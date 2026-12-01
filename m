Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141073;
	b=N/FNkD21500tDsiLloqTUts9fZNS4FHTZdbLFxkc4GS2YSZSLzm0ZNFxmzrxkXEs0g09
	 u/v0q9jxZReJIKxbMn5unA7x7tA9tg2KRW0Ks+9lAHVllCvyx3wxVHKLuR9eXG1B9XRpp
	 6W1g7YwY6PPz39b+Zqsa6shOsJWkm4OR3KxZFXm088kHlBRbha+CQqfWd5fbPMD2uDD1x
	 n3eb6gaInMLbB+IDbW/H/G4/UraV3j8JR6l8UXo7UiBdFOGQqQA4alpkncN6dZDlU8+cu
	 6iZBk8gTt+XZ28i9lpCVPqoc1phOELxw/dRDd0mUmJ3RlAYd/VMsbWikkk1u7QRjswA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141073;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=gjjQfBvN84J4crQUBW4lsjpxgyO8CxmZj67N+Qo+0e8=;
	b=LBzwovrWPHmmDjgXB8eQ0cvbMjwbLp2SGi2eCfLSJrDK9JeVeACE7CB+XNmM46QfZrpQ
	 HktjkgJgeFjlVd5v+aJvYTWgrdBeSp0typdaMATFVPLNac7dgnMhapHNLYvRpL3xgQClC
	 lWRNHTwSNXUjjVR44o6eUCEx3L3GvQw4hosyRWaBOae7DT7NPnVw5dZ432+v9qCIW8Vk1
	 L7C3JAZADX+p26EfaHiI4KMRFMMf58W+PwfaqoZwaXposZVxRDV5Bjx2/ayVAiagz9BEu
	 HW3OrV54PauvW3q02Z/MZljprWRTDHTcxDR/cLWR5nDJMPEa8LebqgC6yffPwlRBEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwTIL6sC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F64606A31A;
	Tue,  1 Dec 2026 16:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwTIL6sC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB61C1F00923;
	Tue,  1 Dec 2026 16:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141073;
	bh=gjjQfBvN84J4crQUBW4lsjpxgyO8CxmZj67N+Qo+0e8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LwTIL6sC2rymDgOhz9eIOCeq6SdT0UvHq667Uvauph3wV/pM7ZAAMOnudflE4v7p9
	 ltvYyMHkk65w917+l5Ngo6CzO10zWp2MKsyQceMKmxlILcaIi5bRgvBY4RAsZI1Txx
	 ADLYDxyriS9dm2y9hPTWrcIhjubht80sxzl9CNcpHSRdUzj6zLRFmnlVlNBw/h4KOG
	 lI0MQavW1ocT+o3WIdN6vEJyLwO6IXiYFeLcE+SmwkTM9Od3za3kLGyrNDYzNvXxkZ
	 dOvIA2fooxup0JwlhMscYu4uyNvGRGhv/H/nTgxqdqr+T0oQqRtRYVneVoWgsVWxI6
	 uDYBPw1gc9pKw==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Tue, 01 Dec 2026 16:04:18 +0000
Subject: [PATCH 1/2] MAINTAINERS: add myself as reviewer for the page
 allocator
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
Message-Id: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Muchun Song <muchun.song@linux.dev>, linux-mm@kvack.org, 
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
 "Harry Yoo (Meta)" <harry@kernel.org>
X-Mailer: b4 0.16.0

Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 895c33a99acb..4eb8aebad2ce 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17767,6 +17767,7 @@ R:	Suren Baghdasaryan <surenb@google.com>
 R:	Michal Hocko <mhocko@suse.com>
 R:	Brendan Jackman <brendan.jackman@linux.dev>
 R:	Zi Yan <ziy@nvidia.com>
+R:	Harry Yoo <harry@kernel.org>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git page_alloc/for-next

-- 
2.54.0

