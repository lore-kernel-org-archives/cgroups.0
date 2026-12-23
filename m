Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998910;
	b=R4Atk0A3aKkFU8sCEjD5KwiHbg+iduUjcW1rOdwrEmQarV3Dp0d06jqtYyqa6EhE2S90
	 ZDZnln8iAWIpfc5NXN77ZG2s/bKUE6WV4Bxqg9vlJXAnl5Jt5EKvXxTlV8qPKjWD8LRAj
	 HSLzBeiSip1kijz6H9CJySCfpkzhHVWO+repTfFRT4WFy9EWRfW+VPPatx7xUIh0A5Rl5
	 hbaXS8j/K6t/OKj8Prvf6/dGGcsr6YPNGVCu9f++iCy3jTW3cqCPvQCO6tcJwN7BQKYsg
	 LGM5+DZmYS8QVuQwq6QRSU8LvvpsvKnkuD2WP3aeuHaRnX8JyDpNaRs7zTTtfsdftAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lu1BbEWrmWQMz+OqIjiIS1es4EXHuxRo0wDHOmS3zOQ=;
	b=TorlAaAb9oZpCq1FVGQZt1QGhbdBq3aqx96u0/p8sv/H+LvAFsrYPHIbNfPw9jTdy9nu
	 GYjDyvTZwvXL99zbhMBL+h4d16P04z+5NeMiLek63SRhn89/4bWxs9Q3sF3waFUGd3Xl3
	 JoNM8qVfgtsd8aXMxInUT4lqTJ+Aqvxh4CEX0wXtoekEdmQ3wgsny2OaBHyRybFSLl5VU
	 gbfoCSvx+HHnjIwrnZ7pfXN/LijE9t4WHjYtgY5y6jfTySnzCoAYpymuIbvdfYefOHjwx
	 8sVa4bzpC8Pdc5htcGR2UHjjlBtbFH3kefYeQOvZEzgVXHf0Fh0iyhQc20V+HMan0uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=g12viice;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F96E606A334
	for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 04:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F96E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=g12viice
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso2726380eec.1
        for <cgroups@vger.kernel.org>; Tue, 22 Dec 2026 20:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797998909; x=1798603709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lu1BbEWrmWQMz+OqIjiIS1es4EXHuxRo0wDHOmS3zOQ=;
        b=g12viicek645aeEZ9AmcTCuRqAnUCLFzqNa3dbGRJPKk9K8ILdB3qmDzv0id55MTjB
         2dhq/XNrQl0rgHvUmBid9kpWhp+x62aAQPggjcMeZLB3/vUJQsEDCqIysT/o5jNx0j/j
         zfWgJgq7fc+Y2BYZwZ9ViEq6qeGnhi0sJczMSN1ZfxU2rk14MIdCanEdsYTC+xhRRKla
         0l68a8vMCKlGsAIbgGtAvMIXGookoUAA9clt/hWOh9R29aH/lyRXWs40ogdRlC8ZbQnS
         bJkG+dlTSjQzM7PkrilGnSCfd97yvrjuirLLuIG01mO/zWQHcawkKgGB6/y84AL06/tp
         4nYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998909; x=1798603709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lu1BbEWrmWQMz+OqIjiIS1es4EXHuxRo0wDHOmS3zOQ=;
        b=QcyeVxZOT+IA5TKbcmMS6cEbjPcvd1yZGsH+yslW2zSjoJJsqtrFQJeY4WvpBysLIU
         /ryIfh/stUo0q24cKTAOVdOqeJDR/03B40uyOWXHBJsFMJKT57xHLT1xrvukV2xjtsjQ
         jx5pUN+IX3Jmhqr526pK9pX114EAP6Zn8FQsvrwtnqdrvO/DdUhEgDPs7ogIbBj516B7
         d88whSvSXRpB3mqtSd5f2Cg7vi273frVhdkjqKgdjAtyXQIdvVs2ByxVSpm+SoU/WrkJ
         2QKbQDVcwSZ741879uHE8b/+b1XDfY5640NSFR0sh5A9U0TjJWqJPJW3rFurFoazRq8+
         CMNw==
X-Forwarded-Encrypted: i=1; AL+hErE6HfvEBLTE87OBZDxdgKq87t9EjVOiV0dcz6vEfrbYjyh8G1C4j0ICgPDs5RxAya2B8Gzv6pBK@vger.kernel.org
X-Gm-Message-State: AB4q+uGSe1s0TjwBgwy2FYOexF8ngJw/3YSgQ5+xDjYJmIcfC1RFWNkd
	O+DFlktM8S80yLX8lyvH1lZTobF0DzsiFbj+WW/pw4cXkQOErwPlokrQRMdPeKq/6bg=
X-Gm-Gg: AZFdTZeG3oxvQ4oNoOfRVAmxPCFFY9Fz0WGTCFJuXyXZCJti0ww1+RsmN/TnZ6ms+Zr
	mBQ4clkoCp8RF83bbya5SJfyrozeH9XPhJObQQdgeJbFi+izKpav9+bhDADzXMmkIcUVtKfoI82
	PQSmkxsdmngx0dA3kGrIcAdkawxTXCk7WzTtUSJFmDsWV4RXAmHRJWyy83iiJSZwvdusEMAYIMn
	/xkzsW7sPVM2SzM7gWSvYxWV0yxD4CSfeBHTrqf0Tzd/Im2qp6L6HaEZVatyNtp/cdfWF9YwsgU
	x+cDHV1ByeqGiw2Mng6ONZUqEqjSHkNRqSITtQfaq4gmSVUaDhxI8RNYLSbKxJydFBbWasYa1u9
	pWkjqEXFLkDKGooUFt+rPyJ0SXzSPOelNjpkYwo4zyngPaBSudTZ3KuDHuplywbqLH0AA83t/6U
	046+jMwm3G+TIF9/UUr397N5rM5SOPYsNc3F5B4Oq6AYGvPKp5wFWL+q/sTr3KBpyILuKkPNnjr
	zL4Vb2rKflrN5fs23TJ6yiRN9uPA2u49CoxzHJV58TJQiWZbs1yTCGPs+J3K/by0V64+trL3wKY
	bNwWkNgoUxUMY/0xhWitVZK8bJa08+zi4qscuHeOinNm+1csBIm8fzEux6VZ1ZpylCqwpIuuFsO
	SwtSmYdlCl8OiJMqC1NHb7B0fjETHuwy7fgSXBFq9xWsGdhtjDgXiuRRAwTvBId7fSir0Pm2y
X-Received: by 2002:a05:701a:698b:10b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1c9b96c9121mr3527347c88.29.1797998908658;
        Tue, 22 Dec 2026 20:08:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm36563742c88.12.2026.12.22.20.08.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 20:08:28 -0800 (PST)
Message-ID: <78ce2480-ec66-44eb-8aa7-2d7a994a74f8@kernel.dk>
Date: Tue, 22 Dec 2026 21:08:27 -0700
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
Subject: Re: [PATCH] block, bfq: fix null pointer dereference in
 bfq_end_wr_async()
To: zzallirog@gmail.com, Yu Kuai <yukuai@fygo.io>
Cc: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>,
 Zheng Qixing <zhengqixing@huawei.com>, linux-block@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261223-bfq-end-wr-null-v1-1-76c67c491baf@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261223-bfq-end-wr-null-v1-1-76c67c491baf@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 7:59 PM, zzallirog via B4 Relay wrote:
> Found with the help of an AI coding assistant (Claude).

No need to put that in there, if you want to put it in there put it
after the '---' at least. Not relevant for a commit message.

> Fixes: 5e9220389920 ("blk-cgroup: skip dying blkg in blkcg_activate_policy()")
> Cc: stable@vger.kernel.org
> Signed-off-by: zzallirog <zzallirog@gmail.com>

Haven't looked at the patch yet, but with this kind of SOB it can't be
applied anyway. Needs to be a real identify.

-- 
Jens Axboe
