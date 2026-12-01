Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141077;
	b=o6fehmFRSIxAEBmsJoY2aH3SKRnRTNJ4tec7MEjnpPNSaLjiUReJ/0mRHzgWMVPyen5x
	 raNdbI0bMIyPx/QFt8ro55rZ4/t60z+0YcjVchUZ/8L2sZkNN48ob3R69J8SnF+rrVJ/A
	 quK/ZiZMyPmnnVC7lwLM4p5s8C6RgI4y7v2smZz9PoCgdNtenDWYpJhLeXiC8E9dutiqh
	 n9ithGLyMID+e7cYs3HYop8RorexqEqGnJiaB0p8hGoCiWrY5UZ3VMNJH21TFawy6SMwo
	 qlfP5z4g5Bg/fQR3vtCLneF07er27A6jLJCiNrQzxZeYOnYzKJNaVo2klf9BKfnl8aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141077;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=S4RMP67kPkZOvsAMQrNvIIrWMOHqnKrh8JbsdVYAFHE=;
	b=axA4QmE9psZqL8zl7nALDD9jWEFK6bvETxd1mduGUn8na4eMd/PggBqq0S8d+DQOESJy
	 B5lYg2ckFrWzxhOfuGc4pwD+rJOlHMt0oV8GrWrjNQdlC/tFw+UnV7FM58Z5eHVwtSl5l
	 I9NKcshPW9g3NtW949im2WESEJoIgDba1JWeVtJYsKBcRtFhARzTuke+zmz7TJPVQCB3S
	 InM+SKSvM8T4Fovtjh4dTGcGS2p4tsguj9lj0BMFJJeXj1iHucHIbPjLYd8Z8lSffMp6b
	 W9AZc8T32EsKjq0BpwYkK0cb7UA5nPf6/4Sajw0fySFvytZT0ZhVsCql9o6Ki+ll/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPSvJkOf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE463606A320;
	Tue,  1 Dec 2026 16:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPSvJkOf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0611F00931;
	Tue,  1 Dec 2026 16:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141076;
	bh=S4RMP67kPkZOvsAMQrNvIIrWMOHqnKrh8JbsdVYAFHE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RPSvJkOfumobNOWAGwlMc3Mdlbj/ERQLdtOAk6ZDFJLvPpkHaRmKcJlpgk5gq0Zzr
	 uwzu3aiaUf0Pc/yiReIU2IVOxKFj4YiLGwpARsVPxY8ujE70DvHZ55/5DAMf3n9rtO
	 BM/c4WsEWAHy+cEVID8IXYhh5929ly03nZP9HNaKsswEijiAk1Q7k+P0S9MvsrvGmQ
	 Xfil3KkjWWPwkk9lNxsw3EHN0lztDPPb5n6X4kQVeCbea1rzvPqJJbvZegjWVvYkCK
	 YiBIy2K/FFCAwZv/HcldfwTgjLQzLipBgZwJJOUI4o15RwSHiPOavRsQU367pgL8jQ
	 TNcUTybWI/d9A==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Date: Tue, 01 Dec 2026 16:04:19 +0000
Subject: [PATCH 2/2] MAINTAINERS: add myself as reviewer for memcg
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
Message-Id: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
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
index 4eb8aebad2ce..1607165b4c23 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6866,6 +6866,7 @@ M:	Michal Hocko <mhocko@kernel.org>
 M:	Roman Gushchin <roman.gushchin@linux.dev>
 M:	Shakeel Butt <shakeel.butt@linux.dev>
 R:	Muchun Song <muchun.song@linux.dev>
+R:	Harry Yoo <harry@kernel.org>
 L:	cgroups@vger.kernel.org
 L:	linux-mm@kvack.org
 S:	Maintained

-- 
2.54.0

