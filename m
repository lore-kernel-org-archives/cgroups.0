Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693991;
	b=tWI8JTa8U0mtjT7Txv8yK+hwVOiAEH3tkKuZtPLRQbPGtlJpWEbjgfu6vSQtoCeQkIdl
	 Xt/yUVJXPZztty3JJMjdQ84m5MPqM1bHN/mMFn6c1QBaCykDHB29SIWrBDmudMQNzrzE4
	 9lGouwK7CrqA32Bkux3oTtjzOX8j+ovGsl8H1e0/5w3FbNjwo3mL9vDGeEljXPA2lwtK9
	 /z11+4AuAbHY+kLdvL6ExGAhSWPKqm8K4M7nlR+vXmcnPbnfscg+18RhBxdFf4XUJpnGF
	 dHiLd9LcqRlQVLHFP0JQL+T0p9gNkLkkRGgL3k4bVndonLjYpX8Qc5Mf+aYbFNFQt9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=24KCI6r7ccZMhEZzv2lCaAbVQIZLD9g/74mUUTsZh18=;
	b=4wDAacw4AwO+JTEEpda7TPN5FwXAhbbQsrJmi1H713S0D/rH8bR39LtKVySK0iLXPrK1
	 gyH3FnVEkfyZfOWj36sHBagTUg/1xS3FproMqHv/cxLI7KfUKKGwnxMV1jyUPfEp4aXDZ
	 MQhsIvSrD3Qm7uIW5KC5Tm79Sxl710oaEqaOTOHxVmlEvGOWFLS1Fb7CNMfyz0wISstJp
	 jVprDoDm+bhQ/Q8GvgNGWMYmrqhDifX5HAsIcyjIB6d6DLxxZrGcAO4atHnTDiwwbR/mO
	 bqSGpyQPXJk+KIEVcGVMjuNKGEcFnjYog0XdmEeqzwQgnsCw+2d3bCBJ5mauYkztIlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEYD1eO9;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B711F606A31D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 01:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B711F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEYD1eO9
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cc751eddf25so2167151a12.3
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 17:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796693990; x=1797298790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24KCI6r7ccZMhEZzv2lCaAbVQIZLD9g/74mUUTsZh18=;
        b=uEYD1eO97D3fnleo1aC2/I/I0P/akKpL1M3OHfFrZB+wi5lNYaauOx37IDwx7OXKpf
         tN7QzgHV4B6pWr1z3CL/VNfbCzu24uOEXbyX/N32G+5MvmXCSftPOtJ+JVLekF6XOnCt
         Ni94zJO/IpoyhP82eSayn1ncBOGaFsxW2Nmu2ABvy9C0Rl1/0OCXi1BHQGn77dZaQAJ7
         ShWM25SVmWtxpL/JEApAPraI1ERvJp2bHSHmCv/EZpt+OS8FpksFY2k4KA/HfPltXzqt
         jncG3ogjlBOXiyaoy+TlzFdIRNO9Nl6GOWsNgI2ERN2meL2iPmcRxflwT0wF14IWh8TZ
         P6iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796693990; x=1797298790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=24KCI6r7ccZMhEZzv2lCaAbVQIZLD9g/74mUUTsZh18=;
        b=ylMieBu9+rm2yhh+wW281yjIbYcxMuYzgkOCSUVwXvV2zjXI2fNfySa810FByPwGiY
         8k3d1z5OEY0MafD3jjDpSTPtpTs7iH4ohUoh885kvM/7vqKtZnodbpDpVS9AXhhsrclO
         y6wRglX7xF1tlMB35itP7T8yUsv1vcQr0aZDzVTgS1+CSRsIZvuoFAKydrdYsVSd65/C
         s+Hb0qyf8B+BheLZZbXgHtTrZToN2JxxxmF7W8RK9KVL8UDQgpXgVDvrpGrOlzixLhcx
         xdK8hsIwvSXXSdZxGu9S+//BScsc8x1VqQsfunJGOHi0t10ZKauiqA/BsQ0zYW8o3iGb
         l4Xw==
X-Forwarded-Encrypted: i=1; AL+hErE9wSnvUpUk8V4BI+9416bah968K4xrb6SlOyUOiGya9NPgRnLReUiwm38H3jPxXQPOtPXX9C5m@vger.kernel.org
X-Gm-Message-State: AB4q+uFhHZG6LcemKZWsP7lTz8x2lO1jGjLPhGLHcQm9lojEiyllVjCl
	Xiuc7IhkCWbc4vlrBdbFruaLEsgOAM9VjUle9o0YNmp14pGc6hzhG3ak
X-Gm-Gg: AZFdTZdQvmrwMdSCABqTj6XxRF/+Csqhz1oLX2iYvKC5dInszbl837lF+YBovD4bCpG
	GbX+8hyaRxinJ9Vg8AjkgBIZ+TPtQG8aFZfyjKkKP6P4v0h8qSeuWG2lPVyW1+8MPy/Jf+zhA6Q
	LvVrCr+yqouEQuy/w90+JeDl/w1c3dIhkryXmfiH0Exj1NfmBCeC989j3ana+Wxze/TMd76TYlT
	yFTHGlNjV83z9omZTJq7WRxHSH/TI0i0M4mbIp3zaj435n75F1WsTMFgE1qBKuq60x2Lgp8P0D3
	V/VmXX/t6eCjeL6Hu3finGA6oe+u+HuQz/oansqVbOuXn+jq63Xx6ZIuFiQoclA/UEUCkfoIMMF
	tWcYSn7tnjyUWcSpf1Y8564JTy61AKZKR+ROk5pJD9m1uCl4nb9C1wipHIOjfPzA1E+hFnKLMaL
	4r8aYZNI4gKZSsYqKM+JFE96jgcPMCQGTd5A/R8gk5ZjC9dCmtPYdumEby3s14Bj1DsFYNtztU+
	LCwnXHU/8QkHJlHSEMrsyvAY3sxXFR3qdWudO2Sz0LTQqMNdyRLJjCK8X/Zn2W1+bGA4dW4ZKAT
	1KU3QxX50XoQy4CO3LhPUw0CK4MR9wVDuUB8TRtyK1pPagFh8asuh80qKMSa
X-Received: by 2002:a17:90b:3912:b0:3ab:884b:65a8 with SMTP id 98e67ed59e1d1-3b5e06628a3mr10569322a91.26.1796693989994;
        Mon, 07 Dec 2026 17:39:49 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c9a0sm1489528a91.3.2026.12.07.17.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:39:49 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: daejun7.park@samsung.com,
	Andrew Morton <akpm@linux-foundation.org>,
	Tao Yi <escape@deepseek.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Wilcox <willy@infradead.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] mm/huge_memory: set memcg_data before a split page leaves the folio
Date: Tue,  8 Dec 2026 10:39:33 +0900
Message-ID: <20261208013933.5-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org>
References: <20261104-kpagecgroup-split-v1-1-f70e947fec85@samsung.com> <f53ea242-be39-4031-b860-f7c4f7b1c11c@kernel.org>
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

On Tue, Dec 01, 2026 at 07:03:13PM +0100, David Hildenbrand (Arm) wrote:
> Daejun,can you take care of this as well?

Sure, I sent a fix:

https://lore.kernel.org/all/20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com/

It sets bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages, so page_cgroup_ino()
and page_owner find no memcg there. It applies on top of this series.

Best regards,
Daejun
