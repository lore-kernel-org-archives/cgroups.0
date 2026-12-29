Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582502;
	b=SexSInxmrfQyTw7QCqs9sLOeAnZjpicAB1lCRJphTewo83JwY6zcJdYO6R9iX4A1OTtc
	 /MSOCPj5Z8wgeLxui2zjDe3E9BAUsxciIq0hLHpqZczWEnubjS/5unQmDAbqyESxl1olc
	 kE1/fWwGXfU0CoyKppbJqGUzrC4sNbdjmJ5PfWZGDf8YHJylM5D38t6c/KHfWZrGBzUFE
	 bggdIBqomrGMoAeOvLdbNIDm5kgcygniAhZXuc+tY68XjaQ/pxK+Wab33Pr3u9tV6Vw7C
	 l+Z73cQ05z0OkvF5jIsouLq6kEBEHkA8dMeEM3bDizj76A96c/9WGQ92fwpMY04WWVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=9xdLe4H85dUa/u9y5+UWAOEFZwVfz1gGubiA0zPgM64=;
	b=hCGNiJvSQ69wB0vwK4ws+8GK9bN10A5Nc6s853TRBSMt6WKxqDOWli7snuppJn+zqBam
	 n9+TZRIMa2Y0+9lnsifckDUeT3BvQakWwTrM6Nt/s+AiY5zykJDEL2TUhTJY3ccyC8LUb
	 LNiuTRBuBIElQX03+yb/Sp2Boj2g4vx8GG0cxiyl25FN6lPgALol4SQjK8HxtI1BgjW2w
	 Ukc+lG/LrCBZeo/cltQ3aWWp5D+EP5jlwYqlThStUvbkIdNhtJq+G51MpFnAXT+Vx3KYB
	 Qi4uKNVF0mXaeeqGnm4tS+0PRIolww49O+RQ8SZg813x/J7GtbhR9Rn61DLWvesMl1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RfcVuMza;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81483606A335
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 22:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81483606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RfcVuMza
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12482475eec.0
        for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 14:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798582502; x=1799187302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9xdLe4H85dUa/u9y5+UWAOEFZwVfz1gGubiA0zPgM64=;
        b=RfcVuMza+B9/9AEa7owyC1suxDpaKd19YCpgf6NsPUvqmC9zS2Q6FyfM+GcFqxq0T1
         vlOlukFsohyPkY1WtQjV2gXeGqAyc3il+lA6f098pCVO3ohIZZdIH/FmqwYFi0d/TBin
         ZwmMbynhjG5ex/21VihM9HjMyATUHfLWCThffzcRJmQs5YSW+eel2HqCCNqfcmZDNIiv
         olmGPCFIl/R6BcuXulifpzZOn5+0dw2wfyhALfz/Mvo5U/XNAK/hypY9Z2GZwARIFuI+
         dm9x048HbKroypdYQP7+gw9SkWsEFQaiv6t7C9ZZ+cX+O2qPscBJSzxVu1DgJUUyeO4V
         J0/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798582502; x=1799187302;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9xdLe4H85dUa/u9y5+UWAOEFZwVfz1gGubiA0zPgM64=;
        b=KKTFsZAL7V1tdiD/fZZ4LqVkhbEWam6jbhy+JAUQJmztBosunnTSJDGdGU18lWei6L
         NGk+UK8ytC2sT6icMJEBjhNA6BTH3XtaBNVqRNZnL8HEaIKPhVD08XMeot3a+R0QOyPc
         cpkjgYz03yufkr3V9NJ2G1eWOrzt/KbiTnllY5UVx/4gY2Lwmf9sVwitOAbEkwGzcikz
         EkM5ZmtYkvWiKc5W7mZVD+wvwJNfLl4wybdA0pS3fTa6B0LkV8pvvMImvGRDTFd8S9te
         DoxSdOzvnMVptdRVxzvVBMQfM4ohWxPIDc6z6y3BhKMd1K/TfwuSwiLyuvbpNftVQhI6
         zQfg==
X-Gm-Message-State: AB4q+uE2Iu3qA/PTXw3jRrZnx7R8qatG94pKihXIKpIR6tZ+GgTrD251
	hYnMcbE8kx5qHa12mQ+7CwVWVXcjVLoJVf86OEF8AX43OHcycsALlLbw9SiFhh6d7N0=
X-Gm-Gg: AZFdTZf3SiEkIyZ2XgVmhyQV6/DW4mHP4H9RlMnzvg3e8RC2m7RyTwUQuObj/1PQlg5
	Gd7xOF1H3oBPTkOzT2EOkl8yMvwhjZCoH7ZUJmgHWDXTTO/kYUCF+RHgOKm94RVaYfSg+xhBsle
	LUfcFuv9cA3dVTb16sYI/vguEagHUBoER2BvjCtoHz7nRnpuNO8W10vqDX25bbzlHQKt9rhx88u
	gJIPfzGRSRW9a1wJnpH3tOnlpK5s0SjivWP3PDiwvDieWx81mghjGnHh5MO3hskptFNXGmAk4b2
	Wcm6rkzP2nllqcLDiO6ULCRDJKLKVOP6rrOawUpZPtSicOBuMdZ3w5uDSJxvBwAGXaDCXi1pTXy
	f2hMOPMbxWQT5tSOQcaNYuP46sXGvYIlXV72/6fzY39J2WryyQvHGICqZiWPR9tfjnoVgqAVd5H
	nFNTEq8yBlBAKVchI04xr7MEda8sPr0RKmrqG10EBJ9Vk7M4ARMWHLhxYeJjQihRdyK2q+q5+mv
	la7E7NOyVwnb+ogHIR/aVZht5XdMzH9wjn2h3wW0sDLLTSZzR1JOTWdgbLUxZ2MlCD95v7rs0co
	aYkoi2KJVy6MhuBI8r8i6+EJovxJslD4ame5Kqxl+0OCxotBagTwtassxl5zxNkXay0Zq1nv1OP
	ac78ReeuAa7jB9tJlZlzovEGOJMMEiLL1jTuEdfJkfEHGGviDp8tiX3ki0mlrmbIA33hIumQn
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38b181e771cmr39169592eec.2.1798582501674;
        Tue, 29 Dec 2026 14:15:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm45547849eec.26.2026.12.29.14.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:15:01 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Yu Kuai <yukuai@fygo.io>, Weiming Shi <bestswngs@gmail.com>
Cc: cgroups@vger.kernel.org, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 co+810e8f3d667f9bed@bugs.sh
In-Reply-To: <20261229173423.997527-2-bestswngs@gmail.com>
References: <20261229173423.997527-2-bestswngs@gmail.com>
Subject: Re: [PATCH] block, bfq: unlink bfqq from old group position tree
 on move
Message-Id: <179858250051.86026.1446097035403929532.b4-ty@b4>
Date: Tue, 29 Dec 2026 15:15:00 -0700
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

On Tue, 29 Dec 2026 09:34:24 -0800, Weiming Shi wrote:
> bfq_bfqq_move() only unlinks bfqq->pos_node via bfq_pos_tree_add_move(),
> which is skipped when bfqd->nonrot_with_queueing is true. Because
> bfq_update_hw_tag() can flip nonrot_with_queueing from false to true at
> runtime, a queue inserted into old_parent->rq_pos_tree before the flip
> keeps a dangling bfqq->pos_root after bfqg_and_blkg_put(old_parent)
> frees old_parent, and bfq_remove_request() later calls rb_erase() on it:
> 
> [...]

Applied to block-7.5, thanks!

[1/1] block, bfq: unlink bfqq from old group position tree on move
      commit: fc44bb70e4e451383dff101a067f0f99eb10b4b5

Best regards,
-- 
Jens Axboe



