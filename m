Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386223;
	b=1Q9Ipuewo2a9UpvtusL6c+9FK/F8Q1ShaHe+0ZySB2o6XD0uWIwY4/FutyxzQzmXpqz1
	 iXzUg+QGcTPg2GFL6gmG8CLilU53e3IJJLZ0X+8j+EjJW9bbbodp4zPnCqTmHifBri4Dy
	 DK/AG2QZPNKlmc40pY9kSxvYZMVHYxLm5W/0hf3GQvw2lEL8xEJZUJSIpYuOQP2RX6Pxp
	 tXXKYA4VFvTb/F/jG2k6ZjQecn1E9dr+eKlOQc0n5jyHdihQxy+LFwqHPoOdJKcfxzqYh
	 rF2n22CsLwCytfgCqyk6fulyfQ3JnUdkt9r+Tf1WUaA6vD3lsA4V+CkxP/b+g4GgxAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=POk7ZdFDakXgLN46oEzyW7a945Dd4vzqSlHkKpLoP+0=;
	b=fvxu6M3hqzBz1Pjcwg/QKlHz10vjYHksIeD4aJgVKlKL0eSzu6RysUFFeiBO6GyRROrZ
	 gsRIcwZxk88neaUscUOXULei+5g2yQSktTx/jwtQxB4pZ8fAf8sMR6143DSdRmhrD9OVW
	 7CVbKbsDkA8SXNI7S0SyzULLexve9lB36U32PkItKCCK/AQd9i89ro///OyUzmuNMpM6E
	 wIUIRiSNreaHJckMlBRKK4FmJB1yvwhwBqem+RAyEI6ZzB8Sb2IRd4qTCT5kIb+nKP0Pe
	 U2P8I5ZBrvMTQBXkw7cHswjz0LDWrFCjrMMGgbq+oxD43B47BBVBrl/lxk1fiEN0Kpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GWt3+k5u;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C012606A335
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 12:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C012606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GWt3+k5u
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso578034f8f.0
        for <cgroups@vger.kernel.org>; Fri, 04 Dec 2026 04:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796386221; x=1796991021; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=POk7ZdFDakXgLN46oEzyW7a945Dd4vzqSlHkKpLoP+0=;
        b=GWt3+k5uN9bws2amC3w+QsmE0ScCFqPN4V3NN2z6Ae7szeoEwxZ5C04GePgfN/NHZN
         SA2eWpy2YWYk5AewfD8cldUMdsXyijKYFUpP1mwGf6ID7IAUym1ZYoGkSuFOngzgcX4i
         jqjmsE2I6HSKVx2oWpUcCBctCvbWfLx1latJRiGTxi8TlcX2dCz5/n75uac/YoI3sORb
         Dkcq7gGGlxTL8+nHIkcFjeSOMd7ck1fVfM3be+rnDT0u/QQYmoQA2nEYNIIc+Vjp7wPt
         yL4dOp0qvWe0REE2eIL7ipT/8SvMLrNTUQTdBO46keWuBn4ppTuAd94tv4EImMJ2DJUI
         rR2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796386221; x=1796991021;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=POk7ZdFDakXgLN46oEzyW7a945Dd4vzqSlHkKpLoP+0=;
        b=1uacA0N8hIoAzOc2c0+qkO3PR9O163SRfVZbshPC0zaxrXpBOU1UARNWBlbp5sTv/N
         dDOsewEQjNgZiMyRWgoGAwzxFkO8MbjFSa8Ivu0NZxb8dcY/siZCkVd+JQ0EhONU5k8M
         e8hqnoBYLgfC9zIeTnY/HotogKN+M58cukAM9+utBDlaZbi/zgmE8bYdUZ4zK4qyp6pN
         FguurQgZE46PjoWvvIq2C3FaSyTDLIl2xGK4lfH+yHtzNwagvJFQ9x5tbBLml//77TNU
         hSdma8SkYFG2W880GqG+Caza3oYQkBZ7cC7scd0ia6aX9PGObm4uA8dfmDwDY4k+EbPt
         uJ+Q==
X-Forwarded-Encrypted: i=1; AL+hErEbNku3nTAkvm+QZp4f938nTfHW82qjXAmyEWua7Snng7oKMhcKbdKvJANGjJk+3mrg3ROxrJIb@vger.kernel.org
X-Gm-Message-State: APuU4Z9ig5eWmhsPfGYySEgKkjrysDErWzL+HwWa4AScjekXRAzLSidS
	qPioMoRQOZ0QLnkzts81Pddjfj8BV7VfC/RvML7ZPd5K/PROTwMRoKzTJtA4kjw1K+U=
X-Gm-Gg: AZFdTZdmAzEPQEy9epzI12DCw78i9lYF8aWUupvRctdAUWUmGIxWH7vF4P9kYHamOMS
	jSVae6ueir8oVQrrro1ibMHe1HM6bSTL9Qp5Pa2AiVG7gsddta3lFbLRu63bOu5yWZVUPpPsdJd
	nwXRnSAKyTw+8jZpU+JyHd8vkC4D1AvaZnSEP7KXLTFbH1pe0IyD5voEmdYN4YIaiX9BJphEGKe
	WZIVeEvY3/Tv68BdX5mq7jhBOsZ3i/YGaQh27WwN3d2pYeTqkEz5OKzdFrhwcqv5Jmp1aVIXlya
	vUTZ0ZpvX9W9WW1ItsKSPkn8nkIT4a+gcMgHP4SjmO7ZMuYs1GF5RYRRBuSA5ctp+TzXeOXjY/b
	yEz9B7Nf46VBJhV2hdVcPtbMonICCT+1HLnQ6FfN93l5NUOqet3YBeyw0r6gyLnp3mj9ZFI7Tvw
	z6DmnZsTiFOhhV2eT7LUTMPF/lWT+xgPP3oCFRx53XI3bapP7CCfqPTopEE2mnpyYKWMr9G9M+/
	1yFENCqfsf/nbObbvCR71LVVZPS2J8A+WRIg3OiBx/yn5XSl8eitTQj4uLL4TTO1+q1IAPRvLNu
	pQhALoM66GcQb4vEXL5jYi3MLTtAp7vC9V0O2UUVnQ==
X-Received: by 2002:a05:600d:82e4:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bbeb8eb938mr34305175e9.21.1796386220771;
        Fri, 04 Dec 2026 04:10:20 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm47208565e9.7.2026.12.04.04.10.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:10:20 -0800 (PST)
Date: Fri, 4 Dec 2026 13:10:19 +0100
From: Michal Hocko <mhocko@suse.com>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/2] MAINTAINERS: add myself as reviewer for memcg
Message-ID: <axKtq-b62IsP_pab@tiehlicka>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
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
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>

On Tue 01-12-26 16:04:19, Harry Yoo (Meta) wrote:
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

Acked-by: Michal Hocko <mhocko@suse.com>
Thanks!

> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 4eb8aebad2ce..1607165b4c23 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -6866,6 +6866,7 @@ M:	Michal Hocko <mhocko@kernel.org>
>  M:	Roman Gushchin <roman.gushchin@linux.dev>
>  M:	Shakeel Butt <shakeel.butt@linux.dev>
>  R:	Muchun Song <muchun.song@linux.dev>
> +R:	Harry Yoo <harry@kernel.org>
>  L:	cgroups@vger.kernel.org
>  L:	linux-mm@kvack.org
>  S:	Maintained
> 
> -- 
> 2.54.0

-- 
Michal Hocko
SUSE Labs
