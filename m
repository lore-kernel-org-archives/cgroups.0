Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817309;
	b=Trz/o9liDib8LYLFckayZO/+k8D41FS5EWE6wDiNJOQRauJpNojLlb1+N/meKxEv2nPh
	 c4Tqhb5btoBNYW3zAMZboOzq3hOBIIDJAyOl8oq4CXdsqSLxmom0LsU3HrsDe+6hom0kv
	 seezKnitOS0w8nTOmuP79IDsXSyN8jUwl2tNOMJV0dugaSKb05sFNiEp638qe9T6WmnzT
	 56m/5wKnPBHhbcvTUnE4Bt6GVts+1Nn98HRgX0N03a7IHBeuclioNEE26fh/A5YUtohd4
	 YgEt7Intc+sdSWRN7qtVNQNgUlT/c/sKBu5BxRhn5jysBKijjIp2NhCRDBAkuWtR7jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XdRTH+m0/PDxUF8TnTLIl4ZsNiVDljx8g0ZWuA0vnOs=;
	b=cmCE6JWYu1wzFUg1BDg5IutSf4oWaPWUA7P9cv/zPjhlW7OxmqPdbf50B2iPAUIIRA3V
	 3hKirM5WJZIJx9SoxbRUsvY0ftKq/kjTnKAqDSbF+GyCgASI7msIpyqNbGG6Sx3aCX2YT
	 3o6lu9OtYmI1LiIIEkq33Ppnaxzi2k3cjUXuHrvLi0OritYV4Q8/16Qx0qlbHjDdMhVgP
	 VioVH6p7dXY1ldDzwmZRgdhGjX5iUCjpLjl+xc6FylsQPZ96AZvY7ckKJx4moI87/37Mt
	 jjO1mPnDxuiMh+donJubW+m33AsCV0X5jtMebb8P6ahI/xnECu5lU0OotoJ/4CW+Zlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNszosMj;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751AB606A31D
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 11:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 751AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNszosMj
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso549970b3a.0
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 03:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796817309; x=1797422109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XdRTH+m0/PDxUF8TnTLIl4ZsNiVDljx8g0ZWuA0vnOs=;
        b=jNszosMjq3kWdi2HAxa1krOrYFsusfgizcuU4I0GnglyuGpX1IMomntH4m7W2emF7W
         kIgpmcZm5n+LUzvZUpE68+83DR73NdCZJupMlj+PRjP7ve33Lmvm+QfkbeIGClnRP6c/
         Ok3wetE3XdvWoaShzKT5IFJ7bnicwqHlyxGgp7E67tIWvxeaDCui4FBgVFjyHCW/QlOP
         Radcize4Ghvo+a65RcEdz6GDQpOXsbjUUDmuVq4HFt426OsNTjg/zfEfQMvfVY1xwS8Z
         j1+Apb/A3zNLpPugVFJx5+c2MYaqmbjXFIyLQfkq/yKLXhIdD6NTzeMwJW0i7LbwuuT3
         0gRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817309; x=1797422109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XdRTH+m0/PDxUF8TnTLIl4ZsNiVDljx8g0ZWuA0vnOs=;
        b=bo4LJhh0wZQf08bVGtJNTiruA7RDTZaYoHeXCVCZYKjmYVtSP6eCVKU/L35L4wgpwS
         JBcH8U3EgkCqqNKGtmAoEygP8gcoyTve4pDp24hb7408GuzMedkU96PBHD4qts5psRsa
         3vYBTIt+xyr07s7V1gjyNjReWjap7Q2R7ByzR6xPX8iiC+vZNAgxYq54Qe/gkH67JlPL
         +72w860DADFP9ca0+s1GdCfp2lQo6FwQjxgFbZ2mL94/f7yzspZ60H7TqjcmwYxYlnHa
         2TOPmVd214OQNNIhI9bZB8jWYhBjHUbw3RKfm32ic7B+Xrh5RNVLM6mvBaeb5/SHMdSm
         2LxA==
X-Forwarded-Encrypted: i=1; AL+hErGJaHPs+aJsJIw+30eBlsLk12vI8qQnyK4tbQLYkzc0jqNHhXCCe84mX7eWn4bbKl/o6mDuFujA@vger.kernel.org
X-Gm-Message-State: AB4q+uGopIPPDzfsltHFMHgVp0FghpwvYba+TP4/7y18wldkt+w5236q
	RiCRZQdmIGDU50ZdXl2mTSfT1mZVH9HtJcs7q+jfe3mNmWQcFrw6xIGs
X-Gm-Gg: AZFdTZf6j1sDOCqvTsgaEphCcEdLQSpPBDHvG/7CXQ8SjJHprpg3FCekfzmj/0ufVYi
	Xh5Q7x9N/JrSfub9L92RwI0XWIxHkSGPT13d1g7RZAFgilqm/vraRlncXkDi3IVIMyqvuX0c5Pc
	/le9IrXo2OLVGYULt6xr8KNp+9/5+w6sgR/gCkTZwcancJc1VSrUGnqWSq7335ygCl9bcwy0Li2
	dd4hMuAFZ0WsrqLjK05zlS77mO2Kqf5smDrUogjLNPwtU6sNrTd34J/h7dSOJKOrsCpcZ+070NP
	OXB9OBbs8pzXByufEnadXp5oH4JXU31/kDdhxWWU2ItRjdmPXWmCwu7DQDBS6dUCo6ZXS70Pw3O
	RxJwrI/2A9USHI8z5n0U4xgFmE0fU3de66vhG1r6mzklsMqtTFqQlB3piZLXXDlI8PvZSXDWeuX
	tAxxycOmfMnilurF0GymxODLAwtjBVC5ZPPBLG9lt5WTgUzIwUHp+UzG6N13zN3CR3jOGJDCbut
	h/DlX7zreT8IQ4GwND5zz9yjNlpturK5/7ibewapiHTZEiSSxY2JpKiOOVJML26HdiCH4del0g3
	cMqDFFH0S6iNFutDS5y5fQtB6EhfoO4cbLKTbVuWN/CoaKR/4qOvjVFU6bbV
X-Received: by 2002:a17:90a:ec86:b0:3b1:3598:f881 with SMTP id 98e67ed59e1d1-3b86f4e7ec0mr2839061a91.53.1796817308772;
        Wed, 09 Dec 2026 03:55:08 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cd9fedsm1886921a91.16.2026.12.09.03.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:55:08 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Lance Yang <lance.yang@linux.dev>
Cc: daejun7.park@samsung.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	willy@infradead.org,
	ziy@nvidia.com,
	kas@kernel.org,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	muchun.song@linux.dev,
	harry@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	usama.arif@linux.dev,
	surenb@google.com,
	brendan.jackman@linux.dev,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio allocation
Date: Wed,  9 Dec 2026 20:54:53 +0900
Message-ID: <20261209115453.8-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209114409.17166-1-lance.yang@linux.dev>
References: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com> <20261209114409.17166-1-lance.yang@linux.dev>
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

On Wed, Dec 09, 2026 at 07:44:09PM +0800, Lance Yang wrote:
>
> On Wed, Dec 09, 2026 at 11:08:23AM +0900, Daejun Park wrote:
> [...]
> >+static inline struct obj_cgroup *
> >+memcg_data_lockless_objcg(unsigned long memcg_data)
> >+{
> >+	if (memcg_data & MEMCG_DATA_OBJEXTS)
> >+		return NULL;
> >+
> >+	if (is_power_of_2(memcg_data) &&
>
> Could we start the range at
>
> memcg_data >= (2UL << MEMCG_DATA_NR_PAGES_SHIFT) &&
>
> The smallest large folio has two pages.

Thanks, agreed. folio_set_order() never sets order 0, and
folio_reset_order() writes 0, so _nr_pages is 0 or at least 2. v4 will
add this lower bound to memcg_data_lockless_objcg() and change its
comment to match.

The result changes only on 64-bit big endian, where an objcg at
1UL << 32 no longer reads as uncharged. Elsewhere that value is 1,
which the MEMCG_DATA_OBJEXTS check already handles.

Best regards,
Daejun
