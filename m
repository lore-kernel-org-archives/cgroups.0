Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940309;
	b=gZWfGCqQInTXFojcKQvLsgqiSpWCpq5EhFoRmC4mwrpZnFxBwAktvko92vkImawPB++g
	 ZlrJWqBiAr2BRpvxW/y/T5+Js+gt+4MRXhn6Jp8aZQNP7F6VqG+JKqKn/ir/TTQA5eTTO
	 HgoQMic+b5H64lDEFzyLWwzplGN7WupqjL4Q3TUND1v4dMoN0X563cDxIdrRQtOwF97lq
	 6OdHe+HbbRXsmQq11hPDSRtaur4SfQz82a6b+egR0b6SOApp2z674FcZbH+I8ZYntDD4E
	 BXaBIBrdsuAqBX//WD6g4GT/qbSshsBfJa5tfZDXYLrh8FD+S+lUb6Zz1hmwNmQfqiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CO-INDEX;
	bh=UPdFo4Uh+ebDGIUdagYeDinSRHFcFU9rK0d5UDSCSWw=;
	b=ST2biik1bIsJ1UvEQp9ABvqRW7HYWgD9hfTtC96GUQTxb1R3hPPt+Fd+9y6/MwSIenEU
	 ehlzoi7FOj4ZK2Q+ed19uu3YDqxMPpymSHw6H6K5qweqAhQMGN7SD/TGkXJQTNZhV+54j
	 cXn5IljBNbu6BaM28K536x8vZu2Ry93VwG01zKLnS81FtRo4Qwcn8vZbLJ0DQ0SrF6m/N
	 EkQ+mbADYiQNSx4bWmKT2KS9zutEKBuIYMfUgdVS/O/bPPvUg5BImw+dK500Ucj9Dod/t
	 cYS9Ml+hKj6R5atHxEKUyDR9/hfwrIRt1GsbnOKhKiFScEhxrG9hLO6frxIMKHcAuTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailfence.com;
	spf=pass smtp.mailfrom=mailfence.com;
	dkim=pass header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=UxSP3CF0;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D82606A31A
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 22:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailfence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailfence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=UxSP3CF0
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 1751E6D29;
	Thu, 10 Dec 2026 23:05:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796940298;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=UPdFo4Uh+ebDGIUdagYeDinSRHFcFU9rK0d5UDSCSWw=;
	b=UxSP3CF0We7NifmFCGZlKRp4nfjG2/lwMrq8MiXCfudJJLCoeYY86x6XdZ31vLbr
	bfzgS4dPZ2B8rby+9Z4SavDAvFbo/rlEBi0vXMi4HO/1u3Z2EI4AkV775EapGDivyvu
	U3im02R3pjoLi6JpILztHMJV9hvzH7NdHqzB8Bf2UUT4vJH7wxDU4oCcYcH+YAnUCe+
	YYK9IQ5OqrTNG03bfNLAwnXN/ymoLa/J7HD4cZAukx3+RGbdhv8rXp5ZobsB8E2g3Zb
	TqHL9vzhvBks21APBL+Dwp9dfyN0TZOi2OfjucB28hg8TBmjtXvHHSZLFaYae9ySntJ
	fPYy7U4rMg==
Received: by smtp.mailfence.com with ESMTPSA ; Thu, 10 Dec 2026 23:04:56 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Maarten Lankhorst <dev@lankhorst.se>
Cc: Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	dri-devel@lists.freedesktop.org,
	cgroups@vger.kernel.org
Subject: Re: [RFC] cgroup/dmem: which cgroup should a buffer moved back by another task be charged to?
Date: Thu, 10 Dec 2026 23:04:58 +0100 (CET)
Message-ID: <20261210220434.10197-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <3a3d3125-cbab-4010-9dd9-766138c0e14e@lankhorst.se>
References: <20261209034500.665907-1-brianwitte@mailfence.com> <e7e61306-f83a-40d2-9e5b-fbb66d8c6748@lankhorst.se> <20261209212725.81184-1-brianwitte@mailfence.com> <3a3d3125-cbab-4010-9dd9-766138c0e14e@lankhorst.se>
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
X-CO-INDEX: ml7BAvpi319T5a21kfzHSTYStUKDmWXI4+wyB3uaSL4=

Hi Maarten,

On 12/10/26 11:38, Maarten Lankhorst wrote:
> Scanout in VRAM is usually a hard requirement on discrete.

Understood, no GTT fallback then.

> I'm not sure whether a separate switch is required [...] it could be
> having a default behavior or an explicit max is enough.

Agreed on the split; an explicit max is enough: implicit pins counted,
not limited, until someone sets one. With creator charging the pin
counts against the pool that holds the charge (bo->resource->css), so
a client buffer pinned by the compositor counts against the client,
as in your 2025 xe patch [1].

The scanout failure I reported isn't about pin counting. amdgpu's
first scanout moves the buffer within VRAM to make it contiguous,
and the new copy is charged before the old one is freed. Client at
its limit, compositor in another cgroup, R9700, series at
97101f08fa87, n = 10 each:

  client's dmem.max               pin
  current                         -ENOMEM
  current + buffer size           OK
  current, scanned out before     OK, no move
  current, buffer evicted first   -ENOMEM

Proposal: a display pin may take the second copy past dmem.max until
the copy completes (~3 ms here), and an evicted buffer may come back
past the creator's max by its size, shown in dmem.current. Everything
else stays at the limit until max_pin exists.

If that matches what you had in mind, I'll post the series with this
as a ttm_operation_ctx flag. Or should it wait for charge_pin()?
If you respin the 2025 pin series, I can run it on amdgpu with the
same scanout test.

[1] https://lore.kernel.org/all/20250819114932.597600-8-dev@lankhorst.se/

Brian
