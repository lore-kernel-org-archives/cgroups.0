Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621004;
	b=hZNaYv0pdO6TB8K4+bnBLA3yDwX+qE6q9EiF+4O3Zthyr+BkFh9M/LkyNUl9MdKjq1fi
	 yV4Jb4ZpSr+0RDqPSJvcimIRotoS93uS95AUnkHy6VjkM3MvXcBBZP+Dju57nbN7x7ofH
	 5FtWHl1xhg4VW8twq+gEisEkayZRJqM0wQfn3gDFZQMY6QS8O6xarqo5oMNh+VpfVfHhO
	 rq99rvkoCXR2X05j2CNbLcNDpUNzPEpiwjIeQCA/U29r+vdRCg3cjGA6veUjsm/ChSI++
	 wtO1fbyDlbylOvelwL/2mt1khWtf6eRtFNsMx7hvRLjCanBy63cXBsqsNAmMryDDtug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AJAgQwZFQqD5g6xuBIjwVttKiGRoE1/5Lk0HFev8FxQ=;
	b=ivby3ZY7ibjMdw6KdiFkJopVBOvwX3IWOz/lYPZt1cOuyAslM69zqjLbwLIFPQY4m3FE
	 Zy84fh1HQaqCPBPthmWqxCom89TnLgP63FL72pZw4a/rJjgHn5hZ4dYYTHJ0c+8vtvltT
	 YvuF03GaI7JAMbuu8cyMQgA35vUaShefuJ1ooW2Ix6OGbaZdqQW/c3+NDxX1oNqCjd0KV
	 /WUMQ4Nh+j/qYGI5KlO6fIZDQNLmc+WvFzPdpttg9u0txlOrpUOjRrRHbV2Iw3GPqLLqH
	 jIXRRrAxOT1L9GcPWw3ceA2rL0apsCA9PzYSkFXgDAbaIZBf4TuDGZgD5erz8HCoIlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AF2xNrph;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398CC606A684
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 08:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 398CC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AF2xNrph
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso6262453f8f.1
        for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 00:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798621002; x=1799225802; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AJAgQwZFQqD5g6xuBIjwVttKiGRoE1/5Lk0HFev8FxQ=;
        b=AF2xNrphGpUZzuhcqYwUdp7zQHnsURaJsBtraRCRzZu4gGTWf5devsJ+NrzqeD8G7G
         6Vvwlh/HNMPW8GYaiQJh865Utncm718x3WJb8UinUpW/9tRORYPnTOUf7V9MJpl5k7sK
         cyd/Bw/9W/X9G16hg7wKgUzBkeNSq0Mw9evQKgOS4ZSKhjD7cwpp7CLEZrSYHPRUZbc/
         UM8AUsCqazKY2CnsyCLrOCvMq9k935b1+gFVp0Pg/30jT4c6h0Ud2yWh1E7EpsfydZfl
         WWnTuEdp3jMs5LyvbTpPt6TM7pZzaUuG91A+TVkf90chcm6+pwtKXYV1vm9GnBSlhW/o
         QGsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621002; x=1799225802;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AJAgQwZFQqD5g6xuBIjwVttKiGRoE1/5Lk0HFev8FxQ=;
        b=bKjk22whH1LmAENcBzGn3zqyXjyAunlcSFvH8RjhOj7G7HC32qFzFJoEXFBX3/BNgA
         VXPucnx8eqEZPvJevneoMu+QPiEL+NXiAAHJ3r0ZMn6df09yJGwqVkSLUgv5nxl1BRhM
         bb+Fep2fq3sEKmZXhrKdX1lB7vQjInCtUYkYUgcZWnvnA5hkrgt2wwDXbIRoprNWyM3H
         NaWcAV+Ra8MNd8oP4gsy+rUdKtlR5LgM8wE2GUUNel+ZnmCf6PHDEG1n50Jck864el1E
         QkLhOwU1ny06cqwlvV0Rr+GlGmhFJrpxecMOcSY6V3RQPLM2pNghNu0lpwXbMztV4ZfB
         QrLg==
X-Forwarded-Encrypted: i=1; AL+hErEnNyZRgLxLHmSPxiGoZWTUUDkTXDJe4aIA4M18u0wdAJY/C0806FuteqGpSdHgMPO0v+cL6ub9@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Bct1CzshWyGiSAPWFXfnCTrJk+Qb1HC6AHEpc1tmEyB6aaO8
	N05u/MFUMfK1iZf4A0qhMPczEduVJhZ3QkED0p5tpGX6Ves4LMvkJoKAcJGVQ9zG6P8=
X-Gm-Gg: AZFdTZfsy5aUHL6N+OdoI3S28cUE2s52cSigz7Vg+ZC9i1PE+BHX6eJRIcjFkNqtf5U
	lFMdqizM59kp+AIys4oU5xNTlEMYCwewlghk1nvLuR13CfwwYTiD1grO51SBbPrmuFrVpIWovwJ
	7Hk/KN6enwJjZlVtMELvcOYBSufTJVjjgHFhZ5xTvcUfnHoGICj1uN3qNCR2DFkjr6SsxqcdNS8
	bfik6+NgFquUBvY09v64Rjpi/0fuRLkjj9tDaFBzf6/sx/iWw2+ak9WIJ1F6z8/ZdfDHtiduYcd
	HdFiPVhN3hhEKu4iBbqNYqgyszR/wBlxBqnBmi4HYRp00h25i10/vPfehtLzivr90Q9n+XZYJPB
	LBb0EI025aZPGmJOzDT4ulaquc0PBBu3nvvz40tuqcM4SozqJ3SVgFdLDMIH+IxADF9W9RvM9Id
	3jkN43+xtBxZTRvvmkIBVczi930eZ6qBHY6cvTSdKn32Tx1cFiqDecIUj1izZ0GNBa8K9Z0qvlC
	AJVTqw+gMXn7lHQuFKUK4Axfbo8326och74gkuLXIULAnL8mr+F/eVbTLc3us8jq7ugBi+YObrl
	OL6UV6YLcT/wLjzjfi0X+LbJDDlZE6iWq/kpJx1BiVIBkxEKU44v0gBndKq+rA==
X-Received: by 2002:a05:6000:41d1:b0:492:9630:6a7f with SMTP id ffacd0b85a97d-4f00e1d850fmr38974371f8f.55.1798621002542;
        Wed, 30 Dec 2026 00:56:42 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm3625816f8f.57.2026.12.30.00.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:56:42 -0800 (PST)
Date: Wed, 30 Dec 2026 09:56:41 +0100
From: Michal Hocko <mhocko@suse.com>
To: Roman Gushchin <roman@kernel.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azTHSZzrhf1JJouI@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <azOARAprF9M7BUnp@tiehlicka>
 <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
 <7ia4qzezreo0.fsf@castle.c.googlers.com>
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
In-Reply-To: <7ia4qzezreo0.fsf@castle.c.googlers.com>

On Tue 29-12-26 20:54:23, Roman Gushchin wrote:
[...]
> Michal, wdyt about redefining MEMCG_CHARGE_BATCH in bytes rather than
> pages?

most of our charges are in page units AFAIK. Slab charges shouldn't be a
majority of userspace consumption in most cases. So I am not sure this
is going to help all that much. Or do we have any evidence that internal
charge "fragmentation" is a real thing?
-- 
Michal Hocko
SUSE Labs
