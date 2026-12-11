Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006084;
	b=ZBdD2rJl/FVGHrM1iQAsA4DuVrSooPTrIUoefJigW44FlNTyNjSN0SKzuP2MknfrNSCh
	 kqlEiDEFcOleDbVjCOv0OXB/tTHQg4DahilKNflEKODZ/MZ3BvH53Z/OGTpkQzWx5RZhA
	 J7PpKh1tu3iBZlzV846daAu0Mof0diPN9Xs60sE7HJZlnPqMg/lSciCwYfPecvQVfXjYG
	 eBG9I2Vzh6KFcQ4gkFdZzdTCcP63dLi7fdcvgggtKiYhAs8SnVLrKJ8YYvrdWed5LN9Pc
	 bM0rBh0ztVNSimERcA8U/xpF5Bmra5EAP7LCjI6L7MXkUGbLSogoSkd/fJWdt92/w0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=d+juNAC0SaEAwNi9diDOIPfxG84xf4f4icWt/yNq+Ic=;
	b=IWaYQJUGCD718gAluv/Rj9jdjVDrEhomm+FqGXH1GJqmRvD7EnWFZv4DmY8+3ATyxdVj
	 fHeqT9cPyVUWivmV/sdvz3lVSxYdLYcKlOLmzorhJKBDsuU4bHgb6XeKqKrUtGW8JVydF
	 PsaBdj6FdLRMfZl0biLZDZZzhRkVZGybUxlymFPjNHrs2eKg2dSmWiMudrJiPJrufnDud
	 cCWrd64liUgqGxQTqCc886oSEWvU1zYiB2AMQ+414X4vf5mG4Mp5EIjiYnQHWCZeKEkdH
	 UOVeRJ2TdpDHMa0G3r1w9kgSmdV1y/8YRvomCucuUXTzMlplx/ZD+lRh+rN3YoqpNyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i66dpwTl;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4D0606A325
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 16:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4D0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i66dpwTl
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2f59de176so886658b3a.2
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 08:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797006083; x=1797610883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+juNAC0SaEAwNi9diDOIPfxG84xf4f4icWt/yNq+Ic=;
        b=i66dpwTl6ClEfd1IiY6bYgNDp45T4Ud85jBx0Qe8551YRXyegb0KVyM2h3xm2DfIja
         A7RhmY/ZyDa3qWeUnNiMmrR5ynFhJYMamVcsr76Sho3QMwlaI1OF8DxPwFkakFoJViSJ
         G352a55rIK3RP/jNNikhTOg4rs7KhQO21X4nclML/cTazSH829PLowOoypwHjN7FoeJq
         18te2TDKDq3v++hG85WS10OvFaDuZjxdQjVjAvb4SgAV2C/gXkVJcVkH+l3Vn63IiYKE
         fWH78q0ebnbQ2LFVT1V4WR/aQgx7oiIRVz/lUTI0FzFIUU1vjgod+LJnwToxNiT322Ov
         2hEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006083; x=1797610883;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+juNAC0SaEAwNi9diDOIPfxG84xf4f4icWt/yNq+Ic=;
        b=PFPmKzHvK4neIp43Ys03zhGxtd0kvYipfJzBRmCTWOGg0xHUJvCsTfi3F+9eRYT+5g
         hfRVx1/F+b9ppr/hDymR2TI23yvafzUzE/6OisFNZZkOf/WaYyj/E4SsL/hSziA4Qusa
         a8h3bF/cerWMJ5J1vcvMZyMHwLbDYokJt6Wrgl6vEr9/4GFefGo5POxc0x8YYEksS3Jz
         KKYt+usNWCwS/KWStbWiqbDGV/TQNeAcJanPQ5QVTHUCg0AH7g42TP6njeiXYLk8SFOz
         oR0u2zr/NeQe2lqx+KAwC8ujwHnfhFtS8po3KL87Ydctb9OK6vwbLiyPB1xKqBSzawqQ
         LFWA==
X-Forwarded-Encrypted: i=1; AL+hErH3aJ/cqWdBT9mSb78Ws1js7iBylJfw26KUQFz/MaUAVVAe72YRrf92n2IjVMxcT9IPxuhiaoji@vger.kernel.org
X-Gm-Message-State: AB4q+uElmow52/hZyB5o2Z0uhABIaln94P5oKU/A6e8FH/AdfMlhAZz+
	fJI1iDJMGBcFeZcYShaWem8VeXiq61n8OlEny3LwBiOb8fPB9Gsn4Qf/JEzby0cRxgg=
X-Gm-Gg: AZFdTZfZCex9UTDUZn0CVuOutEhYjAQFLVMRT+vsj6tVjQxaD0Vld02wx7ZcoH3JOg/
	9WaqnM3OfnWvZGRzp1I4JUbn0Lhh6E/oTg25nEmv+0R6SdadLObhnWr2k3C4/0xc/tPxbOctaZp
	g8B7dyjVzQ/z4zsoCs6rSH6Z7uADQrCmKIr5nwsayhapakKPpLVTyYRvOjw4oiMm6PGK7lqtg9q
	mvTnHBb3Emo3SD7u/7NgiTdYl233qtKSbKTsSRyJVQLS38FEI8AC0cG/KjxF7h0D/nOw20G2lxC
	ICqSuYTwiORSC2SnuhcYTcjZw1QoXZgSAtQnmtIHE+GkCCEzQrXvjocCer7MB5TbFTL32o1EXRe
	bC08NCDYEfoj2L5z8CyraGytVw2obZS7ez+20ESJGc/6qOqeL/RMxXoEyW8bV1o9oTZKeGH3pbR
	m9hB8odTtYr2ZSNbe0+Bqp/M4LVFkkSDtZZZRXq7wLFL7ts6KggI9szGncCbWJ0X9TL0u5+897h
	EtMzitzbgCofCCjVdt7tHqp1C1Vdb9YQ61cZ8+ohsk8JclPEAANXYM6Ml3ufD9Cj6ZO4oNlzkTu
	EvKgnc5Fpb6NZYV2aMFrMcDN+dArE06hVWfIyhJUFAmx4S5C/lm37GFtp1IoXgTCukhg5VLytUY
	iW6AzcHJSR9UhnkOHsNavbZE+ehFSpf2EarUA+jglo/OhLusL
X-Received: by 2002:a17:90b:3c41:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ba82bfc0mr2251787a91.64.1797006082957;
        Fri, 11 Dec 2026 08:21:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c72fe9sm1861791a12.13.2026.12.11.08.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:21:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Josef Bacik <josef@bacik.io>
Cc: Tejun Heo <tj@kernel.org>, linux-block@vger.kernel.org, 
 cgroups@vger.kernel.org, nbd@other.debian.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210-maintainers-address-v1-1-61449d9ed66e@bacik.io>
References: <20261210-maintainers-address-v1-1-61449d9ed66e@bacik.io>
Subject: Re: [PATCH] MAINTAINERS: update my email address
Message-Id: <179700608205.170956.13909186299204747323.b4-ty@b4>
Date: Fri, 11 Dec 2026 09:21:22 -0700
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Fri, 11 Dec 2026 11:19:33 -0500, Josef Bacik wrote:
> I use josef@bacik.io for upstream work now.  Change the entries for NBD and
> the block I/O controller, and map my old addresses to it.

Applied, thanks!

[1/1] MAINTAINERS: update my email address
      commit: 945b30814fc95f5c30ab4d3527dc9892f7392f5d

Best regards,
-- 
Jens Axboe



