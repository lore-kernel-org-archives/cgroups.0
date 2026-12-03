Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297467;
	b=g/U520xGwGFNb4ROv4t2JN08gNEEEaG1ovGZk9jGLhtCbKeEroiU9IlWKekNnvY5JFcl
	 eYWwrEIeiN5GQbCNz1Z2ybo/maq+Zf8Q/HpSnUiKxSn/T0EzG7fufMbRaAwH6Mpi/KS7I
	 9iIv0206jwxttjeFe2+XZ7EvZz9zL0ffWKLqPR8tAjAbzC6XZt737xzX+GOATEDMJ0vK0
	 nOlCDp7hWWTe3CoUIyJKkqWparR2BDtk7N6zQKiTh6IWy+KC10yy0gk3WBLHI+56Dpth4
	 qdHVeRnsVpDNjRWIdBsmATFPHM9+jzWb2qZuNitj8gc2lMpWsLaIOMz8g9tfkCNnJMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
	b=CdwPMsYN+b4eJLtaoCYEr+jRPEmcAk1GyCbw/lzNZm8mS53efM4Ni/nkGNrkIuiRNrbk
	 fZuoRbvaE7jxlQrj5GdzTr+6LKguAo7J3ijHGh7yJKYzJ4D8kDeDLtFELt4AKhl8kDGP8
	 laZi/We7rFedejo307Fy2Eh4T8KXZbrizAHPuuFJVwncTptVTZSXpXgqrlv8EpbIkVRzy
	 a1yL6vC4+z3gJY7i4MMfy19wvQjeJmdRYeCLkM6X6WcaCP58yhSv595cpqjTFKxryLmVD
	 WV5vUBVtRMccatnUspqsfW5eAW3SzayA2KjJjLzH9wOyh3ZBQkKSzdJrWNM5vrGl0VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSLThROl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC264606A32C
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 11:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC264606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSLThROl
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71b9fb2b4beso1965309eaf.1
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 03:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297466; cv=none;
        d=google.com; s=arc-20260327;
        b=k1MKr/EkwwxA5eLxvXPnknkPMsx2syjr9AioZC2x2FSUUdlqYml6vvyY/4098asCmD
         uW5FwaVmKDYH/jWEanBotEvMSPDK8f3iIK37dNG9me0jmwnWPVluuU6ZsjyqVGxNex2q
         DhyYxrhbCP7gV0gv67j3K+qE+v98geFTMXZSylwpo6OsEebu43o5OV35qqLv5zSaQgbm
         e8+xD1XrC1npG+xNGPIHB2/7L9zdqq7mPsCZivXbfRPprqf4sEavcHSnJ0LcnV4j7sIC
         EshfKCuWRGVZA0dywpJzrLokpGkkzS8W3wrGcvTPeUS5HdV/s6G3Q3jKe+Lk4Uc/xaYm
         zuKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        fh=KeDJ3SrHmahEsTQSenYhFZMq6vI1k72N3Jf82Dbc3HM=;
        b=SP1p8MEn42IC0RBCzGUHQgrWzdNgNnF1VVWca9Ls4J8W1pP5b31EER8zT3/nQeBWzU
         uC9lVq3e2lKZKmUDXlxIJlGH/41ZUuRalGKroWjoQiQeLQubZDCERCQEgsXj+RIF+abM
         YuQ8c/OKTieeucsgNK/Sg3JK6Yht+dnJ8Yvr4JDKRobGIBKTNKsOJ6lPkWRbTTh7iUU8
         5XnGuw011JqpnBcY4YSCGyQbrGMDGuTquy3hRp3gegbh4EllYxMa9AlkW79FMHfR7w6C
         0/4jBfEGCWMW+thP+8x9Mp65WdTx2w2ssUUPbAFQ4vGOihQFvbXyyoMWxrl2cp1jWaet
         joHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297466; x=1796902266; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        b=FSLThROlmoStUs/5A8Bsx8UiRCqQb53PegCpWzo4CbtjAeW4fn2KWstNfPAqYnvQ0K
         ojCxawkwplZuCVUxiv8c9Mv6mfZXRlALMFCvBGFsePKLaEMgNOyOxKB+waZZK3xWIB+H
         MAyfq3jztaB+ge8HiJgWowNqeWDfOZ4eB2MJy0Pnytd/bi2p2OZkoHiYjxBLyjN8iPiy
         P+jkOIdz0GvkfGIuhwmU8G++t+uLVyME9Qsl2HwyjeGqfcVFmL0qtsI+gHA/v83oBygv
         Qftim+SBRLd1w1HnZXZLymBqB/yBbSPNQkjAR8jMwBJt/j6ylXFiYIG6V+cMYPo9YiH6
         TYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297466; x=1796902266;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DthuVejoNvGAcsaInpv90rGr0jtB46FFUwQhL0lQxDk=;
        b=hpCiD8mre28Ry3obg5A4aYljZ55dH5ug4tEOS/qlwVEs977RskyjC9h61WJ4ApshG7
         1z7PSSQ1KntWmK1svfdnDvjeFaxYaUZGXiIhu2gIsYzM7DHXy/k2fabqd/c9/WTzkGbk
         DXMEeqUpQhkkF+JSc4Q7zGR5BRzRqZR1eOKOe7ifzBS+goEkVmbG7Ihegdotb9x63HhC
         jJWaZ0gmXLRSCioc5LTYpNPzb8CGymFBnvdCS+LvP0n8jjWiioSre41TVu1FwztR83SL
         BDh67bV5Hjgdr0WquUZfdG3iWDAxBgxvfBHbYAFvrQUS0SudW0bLqLsu+hs6iCoS24o1
         fJFw==
X-Forwarded-Encrypted: i=1; AL+hErHcvyrNFNn5ZnqJvPSttOs/UQYL8YFRPRggEvFs/nX0WhOSbDi48E4NCn/OU0E+juRS3/6FtCQI@vger.kernel.org
X-Gm-Message-State: APuU4Z9FjZt4wIrf5A+vMQZvffM/DWKEZESoc6BccprkY0rYwdc087D1
	+ZlCDIjDeuTaOtkGBxnZssnq3fm1LkxTI2YPDvoKzD1Umbmitb1/gBmWXncDjcuJrmnGLY7hZ4E
	QyC3RMtqbVCHG/al5EMbzEjoqD1OJXuw=
X-Gm-Gg: AZFdTZfZUU6iGGHLkDhuCV23BSjX7BQrDrOLPxpDqOrN+Qogj93wlN1fjVRmFgKeutT
	l2Iv5ETN7+5pa+khnyQCk9qryqNrwhHikX3bRYe4I2qvQdkoh8aNpg2VLUxWLtzenQ8g/+cy/kD
	8+dPon4iq7jKpjgLHylj0xcQE9isirwD4li3e0iwNeZi8XA4j40JnLnuEijz5MHSpAaGdOuuI3D
	7OeTKvcioH0X6iVGuUCT0t1ANNH7u552ElvQ0Pmy05uvd+1ajBNodVn5jLh4n9mtA4VgWEt6MKf
	D0MeLMUb/xLY64DUrGTlC36mG3GRuGgpON3wDRMC8U8fPcw8EPzOQ2VCaFlfkEjVFpj7pmP+IQR
	oOgyfpx3D0FH+pbh2ZFBpKXmFQb2N+Ax9IR9QMr24lvS7hBZv8DCNcTlp6KHUgspbgf2exRWBvW
	cVuSkEShac4RjC8/nC9uBs9YZiV5s=
X-Received: by 2002:a05:6820:828:b0:716:e9e0:5440 with SMTP id
 006d021491bc7-71b865f73c2mr24203802eaf.63.1796297465656; Thu, 03 Dec 2026
 03:31:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 03:31:04 -0800
From: jm5905938@gmail.com
In-Reply-To: <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com> <20261202-mglru-fg-v7-12-5965a96d86d0@tencent.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 03:31:04 -0800
X-Gm-Features: Aa3M54pmsA4LxVhVA-ZlL74xBnpbgN8PEO_c6OvE5QKcngsvX2FgoTBgxvTN1_M
Message-ID: <CANOyQmH6LX+JXdv5urXpNMF1pa-RRiMYqGedUvE_AWeo31Zvgg@mail.gmail.com>
Subject: Re: [PATCH v7 12/19] mm/damon: convert to LRU refs based operations
 for MGLRU
To: kasong@tencent.com
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, hannes@cmpxchg.org, 
	muchun.song@linux.dev, qi.zheng@linux.dev, ying.huang@linux.alibaba.com, 
	chrisl@kernel.org, baoquan.he@linux.dev, nico.pache@linux.dev, 
	usama.arif@linux.dev, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, david@kernel.org, ljs@kernel.org, liam@infradead.org, 
	baohua@kernel.org, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, vbabka@kernel.org, surenb@google.com, nphamcs@gmail.com, 
	youngjun.park@lge.com, ziy@nvidia.com, gourry@gourry.net, willy@infradead.org, 
	baolin.wang@linux.alibaba.com, ryan.roberts@arm.com, dev.jain@arm.com, 
	lance.yang@linux.dev, hughd@google.com, sj@kernel.org, rientjes@google.com, 
	yuzhao@google.com, vernon2gm@gmail.com, wangzicheng@honor.com, 
	tz2294@columbia.edu, ryncsn@gmail.com, liuxiang.277@bytedance.com, 
	ehab.ababneh@intel.com, zhaozhengzhuo@uniontech.com, lianux.mm@gmail.com, 
	joannelkoong@gmail.com, kunwu.chan@gmail.com, hui.zhu@linux.dev, 
	maxmuzaf@gmail.com, hi@tychen.cc, linux-kernel@vger.kernel.org, 
	cgroups@vger.kernel.org, damon@lists.linux.dev, linux-doc@vger.kernel.org, 
	ridong.chen@linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Kairui,

On Wed, 02 Dec 2026 04:18:52 +0800, Kairui Song wrote:
> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.

LGTM, thanks.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline

On Wed, 02 Dec 2026 04:18:52 +0800, Kairui Song via B4 Relay
<devnull+kasong.tencent.com@kernel.org> wrote:
> From: Kairui Song <kasong@tencent.com>
>
> damon_pa_pageout() cleared PG_referenced directly, which under MGLRU
> corrupts the folio's refs count. That flag is now
> bit 0 of the count (LRU_REFS_FLAGS).
>
> Reset the count instead under MGLRU, with folio_clear_lru_refs(), which
> also clears PG_young.
>
> Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> ---
> mm/damon/paddr.c | 4 ++--
> 1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> index b9d83e64a588..4104b8eb76f6 100644
> --- a/mm/damon/paddr.c
> +++ b/mm/damon/paddr.c
> @@ -290,8 +290,8 @@ static unsigned long damon_pa_pageout(struct damon_region *r,
> else
> *sz_filter_passed += folio_size(folio) / addr_unit;
>
> - folio_clear_referenced(folio);
> - folio_test_clear_young(folio);
> + /* The region is cold, better drop the hotness info. */
> + folio_clear_lru_refs(folio);
> if (!folio_isolate_lru(folio))
> goto put_folio;
> if (folio_test_unevictable(folio))
>
> --
> 2.56.1
