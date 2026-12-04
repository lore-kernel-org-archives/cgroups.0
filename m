Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394998;
	b=YdK2x108ezP+VWqe19V2Guh+DxIww6YxzR+zAU9Wnrp88sQE8gEYttN7Tmi5WQktTztw
	 ZVjLG5bfEfJ9qmHCjYH1gAVjmi5CF1LWeM8JtHTU1N4dXWJ8+n1+bt7GEjkik8l2Esq/o
	 F2tMBaDRNlOCiIaMQMlVAVl0GOR1pMeZpxsw0uv3Y30j1FyT1xhtSheAApFduQy4duol+
	 znMslgUbU3vt7Rs0Mn3AYa8Q8ZuO0oi+tykZWYOVfW+cAlL+VID56xjuRrHU/1xBuFjZ5
	 UukgyBLMehL9ANipb2R3Xwsfl6ja7l5HRgtTerBlzHRtXgeibXGRYTILfRVwHebvWUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=0Kx7N7LD5/LbVyJB0nsJkb5xPyfSlXaEOSyKTCAW/iQ=;
	b=o7RXm1P8kNHWjHLm2yrkGTEvwRvy0TSKzRzaKJSZbdhWiv9lk84OpMCzC8tTNS9Xiol4
	 vPqhOr/6nMSALAEX8JY3hr29HiHu3hZU4DZLTB+QiuPlL+zZeUb264sHg+CWJ2BHEi1E7
	 q/4+3kEy+nXqy8k65yCNqOkAZiA9PN9K138noJe6B/uV5zuvS44mhkE5SDpLLxzhrbKaz
	 FzlMBE2uUzhpsRfFcxOp+LBhc/3zW0X4ya+3xjrcYArKqNKuF+nAI1BSaHVfZ6RL3EjsW
	 v475e/f77zHye8XIt3PP6410LGu10zV2/TRud4jUjugF6HJ1ckKFIhwBqfCUmA8WEWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=RF0VxEwY;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 738A2606A32C
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 14:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 738A2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=RF0VxEwY
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d543b6b6so6210257b3.3
        for <cgroups@vger.kernel.org>; Fri, 04 Dec 2026 06:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796394996; x=1796999796; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Kx7N7LD5/LbVyJB0nsJkb5xPyfSlXaEOSyKTCAW/iQ=;
        b=RF0VxEwYrqKBYQCjDz5/aiJ4IM8LAmgAGY1C93Ax4HX5qSgbPV/GjitxpicotD9Us3
         ZdIvDTb8/1pehpXnJ5Ol4IvUah0B8UI+P7QXSUsaqNtcWS+NHxTeddRrSPhxUdr+RnNa
         9RGFKm93iArd8LyEfa0YNX+qcRMFaLxNFBXxv2oyVlEQRlvSc9oVOyEd5EjzEo08dnCS
         dBSF4U/oRs21+Q9UpuPJZaBSL7joR/z70y/YkTI+vNxWGgW4S1FgCdaIlejvgkgimbnS
         ASTe95gY4YuXKkQYhkvy+ib8wrE7Sa2/KkJ309uPETgaSD34rldZMMlkdz1ODvhb57Bt
         Z5mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394996; x=1796999796;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0Kx7N7LD5/LbVyJB0nsJkb5xPyfSlXaEOSyKTCAW/iQ=;
        b=fhfuZUdoDoUog9wPzUe+GxoETjmbYrINmMtH12E+GmuTzI+Q4VCbm08fmHUtNlV+21
         hWuM41m0xIcM6VmNcVxq8AFJ7b4oI9pU9kE7IkR1RJ4ZPsspfoKiPpcz/e2OkCyBjUWu
         9xErpeKVlZeDuTd+HaXsfnKN+LNbg+bSyQ3MFGUAlj2VsQZrJS8CpdC5xgHkw7QzUYn5
         aOKvUxRkGPsynZnERIbJPFD4nNaHft2Cy8IzZ4HwFUO3/TLqtyZPgZToiXuMOm4yFDVM
         ly1CRbvldrZBuMi1YsbRsLC0jyEfVLmGm786zhp1zvx5ipP8VI7dMGcViU/7uVhGj4TR
         /ySw==
X-Forwarded-Encrypted: i=1; AL+hErEwIPvEm+Z2UGu962PxdsNfHlKkenwSTo4u71BHClmscIarqi5ZiYOtnU1v9HDhlU2P0tU5PE7G@vger.kernel.org
X-Gm-Message-State: AB4q+uFCvw+G+5ocFd040StmzuMXTErXKGOXcnOjbaZbHlOiAuEMBy1i
	FTBygYn8/G3zZbhXCnkSfL1xa3Q/PR4WLX7fxyIAWj4Ns0VrT9TzDrCrMMcXZ5FCnlE=
X-Gm-Gg: AZFdTZfD55VHW7qnLCewCyQPkXQmwl5N/Xm9BiLzV24m5CiEmg0243jY+O5RYwhJ4df
	4qlFT9AX4hen6mjQyZcNgTkclISL87jmKYGsukGrswP8adUjMQagxuMWm+hA5s8dZukbEx9dE2u
	wQDhDkp8b4hgC64BigSDctBMx4KcnFYeqVzXMCS1PHHP8U7dHTszhiYTsvEx83WYhlKvIrCsBMN
	SVHeJFS5Q20YWVcir6kNqYN5FEfK/DURpmwHUukZ53pviTkhJCNRuky12FEJ+Z5BPrqr/6vRjRG
	8dZhX58uVtWWetImVq3oACsQwb07RvogdKO1SzdiWiwPPJ7xiz8uDomggqdS3oaTPlYxhbrcllP
	3HRN7h7CNE0xJE6SGAK+wCRH65zcUiDTJ7SkHPh4CxUTlrULHVUkiEL1BiPRTtOdsGPaQZYE5TK
	njKKLmQQDEH+vW6IqKPPDoChmepA58SwZ0hO0IwMsjE+YVEbThaD3zzyTeEa6M4Vfh/kKBMpoV/
	l8zvDGTaoNGP+NwcoPWhtSRPJuJhqKLWpAVsaE7HXJVhIt5zIkRlbzlTnoOm4r3PJWprDMcGqhc
	5x9pFpDuRIc2p6SSH5O/wsL5qw==
X-Received: by 2002:a05:690c:7105:b0:8b3:5b88:a20a with SMTP id 00721157ae682-8b660d4739dmr9487137b3.61.1796394996342;
        Fri, 04 Dec 2026 06:36:36 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b658c45ff8sm10307287b3.0.2026.12.04.06.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:36:35 -0800 (PST)
Date: Fri, 4 Dec 2026 09:35:48 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: Qinyun Tan <qinyuntan@linux.alibaba.com>
Cc: akpm@linux-foundation.org, mhocko@kernel.org, roman.gushchin@linux.dev,
	shakeel.butt@linux.dev, muchun.song@linux.dev, mkoutny@suse.com,
	david@kernel.org, ziy@nvidia.com, baolin.wang@linux.alibaba.com,
	usama.arif@linux.dev, david@fromorbit.com, qi.zheng@linux.dev,
	yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev,
	xlpang@linux.alibaba.com, ryncsn@gmail.com, gourry@gourry.net,
	cgroups@vger.kernel.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 4/4] mm: zswap: mark the zswap shrinker
 SHRINKER_NONSLAB
Message-ID: <axLPxM7DUjURvh1T@cmpxchg.org>
References: <20261123105334.2524066-1-qinyuntan@linux.alibaba.com>
 <20261123105334.2524066-5-qinyuntan@linux.alibaba.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261123105334.2524066-5-qinyuntan@linux.alibaba.com>

On Mon, Nov 23, 2026 at 06:53:34PM +0800, Qinyun Tan wrote:
> With kmem accounting disabled (cgroup.memory=nokmem), memcg reclaim
> never invokes the zswap shrinker: a cgroup under memory pressure does
> not write back its own zswapped pages to make room; they are only
> written back by global reclaim or once the global pool limit kicks in.
> 
> The zswap shrinker is registered memcg-aware but without
> SHRINKER_NONSLAB, so under nokmem it is treated as a slab shrinker:
> before commit 03375203e1da ("mm: do not allocate shrinker info with
> cgroup.memory=nokmem") it was skipped by the !memcg_kmem_online()
> check in shrink_slab_memcg(); since that commit it is demoted to
> non-memcg-aware at registration.  But the zswap shrinker is not a slab
> shrinker: it tracks zswap entries and resolves the owning memcg from
> the folio's objcg, independent of kmem accounting.
> 
> This was noticed by Michal during review of the patch "mm/list_lru:
> don't copy stale shrinker id from non-memcg-aware shrinkers".
> 
> Mark it SHRINKER_NONSLAB so it keeps its memcg awareness and runs
> under memcg reclaim with nokmem.
> 
> Link: https://lore.kernel.org/lkml/697713c4-0857-485b-aba7-c74f37a3c8b4@linux.alibaba.com/
> Fixes: b5ba474f3f51 ("zswap: shrink zswap pool based on memory pressure")
> Suggested-by: Michal Koutný <mkoutny@suse.com>
> Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Acked-by: Nhat Pham <nphamcs@gmail.com>
> Acked-by: Yosry Ahmed <yosry@kernel.org>
> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>

This also fixes

https://sashiko.dev/#/bug/linux-9e938a12-299b-45b6-bc3f-dfab34a0132a

Would you mind adding this to the changelog as well as

Fixes: 03375203e1da ("mm: do not allocate shrinker info with cgroup.memory=nokmem")

please?
