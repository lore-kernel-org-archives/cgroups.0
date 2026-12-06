Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574524;
	b=mBJk8YUFViQZC2yb6PvtU25YfrakVtfob7Q16QRgrHbnlMRBs1JPTI7QElrrjpKgH7VD
	 ISKXY10amSGPouRPllfUDJiFfVUYCbLcuqD8Jiw1kI+M2Uw9TnNXqnt7JfcJ+mA1Jluwz
	 r5mgAueGGlCpK3aUexhizKt4QaDjHiIG3wr2o0mWRS9SCiH7so/LaHoS/tvW8+PdOjUKb
	 D8oBT1ifB5M0M7djR8WgMAaix1SCAHoV3XOF1tlKtakEIcAvFPV7mcv3GPGGZby5qBkaC
	 Fm+IJQ+b2y0clWXSHshhSXSCrKC/h9wUwZtHhOmzNKzKRUKqRZ+NbyD71FPU5bz8NSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574524;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Fa/mGRCBfZvYbMD8UT8XXvqhJ1ZpJTcb9w44uzBBjtc=;
	b=ppSTfrB8VHZ6FhaXc7B49MhDl8LhiyfKp7s4aOCZb0DZskm9lmx0JrDF+6x0mguw/+JW
	 gyOOi/ke2BLrohru8Pbluut+mSFaEESjslXDBVpbbX2fCDkA0e2Felk1mcYCXzULOPzJF
	 GndxteESLtODTSa2EhFBk/dIRDwIHh95LGKKKQeFZcVBWgTHWO+IKrkaJVuPO7FFgu34z
	 YMZzUgczqRFc+ZXqThYNztj3etmjUW/rBv0syKPZAj1U4pzCzm/dqT4bG3IUxrib0QWva
	 bXXoBV59lEiIaJFcQVum+6ANYtwzWNdWLTy9yecvg+2OlDBbZ8AhZAE2jEPfgTl2e8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vnRwDalx;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3B47606A31F;
	Sun,  6 Dec 2026 16:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vnRwDalx
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C480B1477;
	Sun,  6 Dec 2026 08:28:39 -0800 (PST)
Received: from [10.163.177.211] (unknown [10.163.177.211])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 232F83F7B4;
	Sun,  6 Dec 2026 08:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796574522; bh=Y4/IIPXbEBnAOZh20phbTRMg4IZYCFEZD4kU34kGHIM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=vnRwDalxEZeNDMe+qf/JkhXZnzhONySjrq9EAPpXoyOaddWfch9b/7C/+iyFjDj8m
	 hJfNs5HhE//JPkmTyHYIbbW548aSumMQtQnCqHerdDorFCUXpuS5qw3SFky01f8eEz
	 bk9zsgCQmQhxe+i915RX61lyORsLwnvEBhxGNyeo=
Message-ID: <b6db2834-dcc1-4e02-a9ba-68a2c411e5ff@arm.com>
Date: Sun, 6 Dec 2026 21:58:35 +0530
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] MAINTAINERS: add myself as reviewer for the page
 allocator
To: "Harry Yoo (Meta)" <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Muchun Song <muchun.song@linux.dev>, linux-mm@kvack.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 01/12/26 9:34 pm, Harry Yoo (Meta) wrote:
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---

Acked-by: Dev Jain <dev.jain@arm.com>


>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 895c33a99acb..4eb8aebad2ce 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17767,6 +17767,7 @@ R:	Suren Baghdasaryan <surenb@google.com>
>  R:	Michal Hocko <mhocko@suse.com>
>  R:	Brendan Jackman <brendan.jackman@linux.dev>
>  R:	Zi Yan <ziy@nvidia.com>
> +R:	Harry Yoo <harry@kernel.org>
>  L:	linux-mm@kvack.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc.git page_alloc/for-next
> 

