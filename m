Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175998;
	b=2FWq2u/KUDi9fC5wRWFVFirJf+T3ciDzyK/lRjGclFrHvOKMYqsS+3vOwdw0lg21hzIh
	 4/Pd7yXJPUfZO/L/ZWUfRK+Y003SmqfaHvMwJhBexEd2fL58xl2bZDkrSOWK4RGY9Tgq8
	 DM6g7mcxWwNvzwJTi1gSu2VAsHAwWM9aDcEIxm94HykqTgWF+NvCz1ULvKT/sBerlr7tM
	 gKiNI/G/VeFHef2xRwI1+hH5G6Zb7NYnvbN+N1yFkwbwmCeugFpF3vro1cedhCXdaS+bo
	 bdPqo6n2W1g/Ap1GtogCVVKuIDtNVd3NMTmOXHyoM8puOc5DWZ82QKdq8tMhmCFH8Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CsyIXl7H1tb9yu5RKDkPi7em4gqMdhqv/xNtKa8jNoc=;
	b=ZVpzUmxv7gK1cCtGIsNLHH9obdRGdJpY+aEmh6bd5dlvdMlFaFpv85hCDcjC0vH4MDsf
	 unKe8hIvO9gWdUb+/yoiQ9uEEJNRZEcEcIXE0FG+5kvszYyzXgSyEF9MhSOoW29pPcVGc
	 yRZSIuQnyRU6qcHlOh4EH/oV0KUD+g9IigXwlSI/WEkk6OiTD/Q8O4+hBQhpKF9HbRw2/
	 DFP97Yif1AnSXUaakjPb68tPz+USnfZuoYaDOfX2IIwoWGQhv8GpwG1ehYR73J+TyZ+GB
	 Ki2a7odvtMewPqReAqPj47mb9/hXkbK2PQ83n25MTTw39MZT2zoCzNdl1yVdz3R+ygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNaWjEHQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DAF606A31A;
	Wed,  2 Dec 2026 01:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNaWjEHQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B244F1F00893;
	Wed,  2 Dec 2026 01:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796175998;
	bh=CsyIXl7H1tb9yu5RKDkPi7em4gqMdhqv/xNtKa8jNoc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eNaWjEHQT8lB7vTslOTLR6QL5F+tYHJY2RreeufGQqyx0BSqOvK2b8N7ahT4ivkDf
	 ZiJ9ssdewEQ1u9G/ZWGF5DKe9S67VmebWzsyUKxKqTnKxB6lMBTAeqvhBZqtNcLisg
	 bFXWLcq3dZAz/nFIDwPkBxACpHCWdBUfguDS93xt8usJFKW25HGo0mhmDAxrxM7arl
	 br5T6gu+Q8b/btN9YWWFaspZ9h72ysecFQOrVORCeqELEez5VkhIFyDpPiPNxZT/HA
	 jsYn+KQo3S+10dnMbVqd/P3cxPUR264SDt4xfQZSVIS280Gw9F2LKbfDx2+PJQIaWk
	 qqV6y2Gx3Kn8Q==
From: SJ Park <sj@kernel.org>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH 0/2] page_alloc,memcg: add myself as reviewer
Date: Tue,  1 Dec 2026 17:46:29 -0800
Message-ID: <20261202014630.91831-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
References: 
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

On Tue, 01 Dec 2026 16:04:17 +0000 "Harry Yoo (Meta)" <harry@kernel.org> wrote:

> Looks like I have decent amount of interest (both personally, and at
> work) and some grasp of the page allocator and the cgroup memory
> controller.
> 
> Let me add myself as a reviewer to help reduce the burden of reviewing
> them. I'm pretty sure I can't review everything as my capacity could
> easily be saturated but guess I should to keep trying ;-)

Thank you for volunteering, Harry.

For the series,

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]
