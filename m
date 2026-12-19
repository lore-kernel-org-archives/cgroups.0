Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797714116;
	b=22jLd43zRytHwY98XP2+2DDf6Jobl+j1tp454EzrHKal0ssORV+CsV5/4PQ+k+dlNLiU
	 MgFuwi8v5Q5OD6eZk6AajWx6538TYr8PhikADXW+LBFDcr976V1LMkt1fC1pnnnhCHUir
	 d+GU/kesL+Ie6O34+chVA3HanCZRvXs/3DV0pajKeFQ81AeZv5nQFQZu81VdyEK9r7B43
	 Z9FIFUDnxI5CPlFnJlko/JeqXwdrH3dUDElZ8xMtVDpwOiTeVwYpb4pnt2bUnmyHoj2jz
	 Pp/yGzkp9tT6MgsT79lX+GobvbnzkpKS7Ht7pVTTemtbCXiYnX+9qW+EM3u7WEIR0Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714116;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=07ZILco2nUYhu6vgTS2NHowOFrmX7bEJ6IoIgDtC0ys=;
	b=CpWc7/of5AH6h3ZJhcJI4cmdqlb/plOMpqTXzRt8fgLHHVbJSHngTONgcEiefk/fhMZX
	 oMAbBMyFRr8rEs+TBG6iBXwbQODe7vbgcEpWGz96Q5zZ9A3mRrT4kqo8JocHH+pWXi4tO
	 oLEbkfgoig6UjUCZVrHwcQdEiIArQXJ7frrSNBT7dn4e21XBlp1vci5T4uNx9Md9NMAmK
	 Pk3o1znkIFMJnUs025lu7n3eK5/WMECqEBKfW20jXO8yGsrIE6pqbsoPRg7jjD8AYjbE7
	 KBkaD59ctUXXBaa1b7EY1o5yaI9zlETWefH0TNW5FfxLzf1grB1yMUvElLUIYJ27zVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xo5Eyl5P;
	arc=none smtp.remote-ip=95.215.58.251
Received: from mta1.migadu.com (out-251.mta1.migadu.com [95.215.58.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9932F606A332
	for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 21:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9932F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xo5Eyl5P
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=m9bmb68TpJ2/e3DVyI0YOJ4xMXoo0B7wbTHdf5wregw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797714113; v=1; x=1798318913;
 b=xo5Eyl5PXK/QKZONf/83ifGvh14OXPiHrXJxx8CXaxRaTuHpRqgID8UEJtTwdmJNbrDUEvuo
 IPVHkWrYPteaAtZDclpgj8cmrq7KKsS8Xssvo323kCvlrtCPVIxofArmI/aJ2jdB8YWQ6ruusak
 5ih54rP3GHqqHmi7vFmW7enc=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 98bcedf5ec93e0ca;
	Sat, 19 Dec 2026 21:01:53 +0000
X-Mizu-Trace-ID: 98bcedf5ec93e0ca
X-Migadu-Flow: FLOW_OUT
Date: Sat, 19 Dec 2026 13:01:48 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
Message-ID: <aybwpwJBBXba-8TY@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
 <axsORlbPDkhOIeNV@chrisdown.name>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axsORlbPDkhOIeNV@chrisdown.name>

On Thu, Dec 10, 2026 at 03:40:38PM -0500, Chris Down wrote:
> Hi Shakeel,
> 
> Thanks, this looks good. I've reproduced the issue and stress tested it
> under various sanitisers and things seem quite nice.
> 
> For the series, with the kernel-doc warning from patch 6 fixed:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>
> 
> And for patches 2-8:
> 
> Tested-by: Chris Down <chris@chrisdown.name>

Thanks a lot Chris for the review and testing.
