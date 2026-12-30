Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620483;
	b=BaWJhOUXo3wKxYdNMX3oVz2I9dsw1UUOJI7fkrm3AZ9iA61iz9qByqwzAfrG5NRzoQIr
	 mLVf5aqtySsOnzf9QtKIMvYsgJ2CfbFbzPFiqtdu6ICJY4yY6eMfVcwHKvTFCs8Yq6tob
	 gwb4bHUcXCJ9o9q5hrL1qAXbGTLCrWPcqqLL2lAsiOZqLku36/zSC16evX9waeaAO9zc/
	 jyyiKkrFaLx1cXLmyArGap+Qf/COHHwOoCX+ZmH6aXjggI4Cnj5XCQtzJZz6ThJyrZx6z
	 mz58D+oCr4LG/oz2FiOA86TXjNN3FaPULzQkUgmK3hb+zzp676N4MQFINtasc94JdUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ka5e5Sqs3lWLcNN6Ib67+uCiLbMGPZjAzLur+60MNhc=;
	b=bfHTxGuvGFm8+ouBKvYA6fWBvRR9vjwzAHE1t0dM43uzsQlcPA2r65d2Om5kzQaxAH88
	 FFD6O0Z8V+eFzSZqZkUDv6fsH2Xjo3RwGOdc2ITLMF0VG0fRhHd7F8OnxHf0Q1JJa6IF9
	 VGC9DtHbSRI5uXTIfogcJthrtcpRgY8+kfMTqk9QpXNrhz5IQuW4SE+MCqf49zdeosz/F
	 fLPujAyyHRH9AWX03YIh44/jmEXMG2V5gO7vR7osVCQ655rm9FQ5lz/cfmV5Cf7yiTZtA
	 8ZZ+KGyTTm/FCaK8g3xwVOIB/d5sVw7uLYISI1wWB1925wVfv3VVuMUen/nzsMaityw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IOsrNz6+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28998606A687
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 08:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28998606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IOsrNz6+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso4236098f8f.2
        for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 00:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798620481; x=1799225281; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ka5e5Sqs3lWLcNN6Ib67+uCiLbMGPZjAzLur+60MNhc=;
        b=IOsrNz6+B4eVqUOWv8cof1hf9fLUICWnxERi4nS8AQ7jnHB0/m4KK0qeKdXnZdl/gS
         NBGJIjPcswvE1PCfgJ/O+8ei5QveYx1MNjPEyxuAmrAdbHTPswq0jsqrlIhxYCrc0z9a
         lzK8okZ5BLQpwzdEqWZXKcrsrJ/8+AguYfDSdGxnuse5LFWWdmuIjGuwHhAlxV94ERCe
         VUEFNr/Z08A5jxDL5DccsxeyidqfS/Pru24l4K5/Yes4mptLg2i/lEziVT5C6HVIblNQ
         Fk8Hq0YVBqd1Rjo3mDKdrrGmE150M7fKUrp/on5IDBLewlQ4+cD2culqjEW3E6V4+4SS
         6ndw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620481; x=1799225281;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ka5e5Sqs3lWLcNN6Ib67+uCiLbMGPZjAzLur+60MNhc=;
        b=u1v6miiNPxdOIUZKrY/j3bXzH8+impG/0dEjew9qtmgH0mGV1wGcrafV18zWafLWtN
         u7rO3vI34X00RrF9JWku7DD0RS3IJF2cOE3Yav18/MY81jBHuY8C3LjJ2BJkojUlYJs9
         c0i99X9Gt9s4qXWTI5QCDYe0+H/BevLNcsRD5y88a5YaRX9ds9LbjlQR9Ga5nhi7rZAb
         0uw5wseZ242HnqkF94AYZdDzDwTzaZsg9HvbaRcfl0cNWSY9YZNYjXQ8RDTB09tFosL3
         N2p5xiiN+FDPN1dvw1ge1pJyIKogsIUQMLOadTt58phNkP5SqkXVnCPhj7OraGzhUVol
         VZDQ==
X-Forwarded-Encrypted: i=1; AL+hErFd+PS3br2OOk7HM6xKjQfByigfHCNcI09GONfQBu8oBQqp055oQ1wYGM8cvterEl2FigLaMHlJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHwdO+HeUzrpCS17zq7GuyHxUdKjGfNahNKx+pVBHF+4KBU13DT
	S13tj1ywD7/xkzY1vAFHoAt0UTBEkpspOTglXPeDGnaCkKfW7MQU1w7PdOMoodlG03Y=
X-Gm-Gg: AZFdTZeYH+Cv+FPTn3t9ZH+BCMHI/+dw6itDbtdicZsQtXk9ysm+qkNIvzYbPq4cFkQ
	YgGMsNAKJg8foX1pE1fvpcRHcr6BBGWDOOYCN97FES1oFczQPJOtIxKX2363xZ+DH4fOXSVppFU
	7H6J9MWgxvOb9ce/pzmxKaSVJQQoKL1wGYXNgCLs72MLawHPYQGay7ylkrm2oi2x141PTPXHU9R
	91kHFbYFhY15CiZIt5JNjOQ5KL2byxuJ+MXGFPoNQpdy+rGxYp+Jh47ISET2/bLOF5vgB8nHtwg
	MXVsXqlWb/9ys5g87nawsdQx/Urv90yDCwoLEJZ4DvEI+DQ0ZahHU9vS17Fn2JnKDm2xbzutbZd
	5WduQrDbl4RZCwqfmPiwJLJCmqstxmjRSlLq2YbsMRkUKO9TUEZd0bnuA6Imy3XZyl/Srakwy/c
	SFZJNOTsuu9mCO5Bca2V7SrD67uhWDWB/tmowJJGt3g0ZObWwY6qtGptXkOaD/rwgRzhvfIPbQL
	buDCUExavqbHNGG2y6OvYtjgOKov34m505aN7F1CclbfKx//Dt/iF4pO90pSOoepPPFH9VT9aEM
	SkZow2Kg1u/FPvQ/Li7ZN2vXnbnZBcTkMRehoJGMkhElw42C1iXmEadL4p/Nqg==
X-Received: by 2002:a5d:618c:0:b0:4ef:f93c:85dc with SMTP id ffacd0b85a97d-4f00def13fbmr35484037f8f.38.1798620481448;
        Wed, 30 Dec 2026 00:48:01 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm52293372f8f.8.2026.12.30.00.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:48:01 -0800 (PST)
Date: Wed, 30 Dec 2026 09:48:00 +0100
From: Michal Hocko <mhocko@suse.com>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azTFQIUd7w98h04r@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <azOARAprF9M7BUnp@tiehlicka>
 <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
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
In-Reply-To: <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>

On Tue 29-12-26 15:10:42, Robert Kolchmeyer wrote:
[...]
> Thank you for looking into it! This patch helps a lot (reduced
> OOM-kills by ~80% in my local testing), but the significant disparity
> between memory.current and memory.stat remains (this can have impact
> on Kubernetes pod eviction).

Thanks for testing! I think we want something like this even if it
doesn't resolve the problem completely. It makes what happens to be
timing sensitive misbehaving more predictable.

> Setting MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT) fully
> resolved the OOM-kills in my local testing and also pretty much
> resolved the disparity between memory.current and memory.stat.

Was this on top of the patch to wait for flushes or without?
-- 
Michal Hocko
SUSE Labs
