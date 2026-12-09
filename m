Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786531;
	b=A+5qEzXbkL7e8pCn/zoTUf4SN6/BTiSI1XJFW/w+ERVxCUKbSleNVg/C2xV4lx5Yc6Ve
	 xmpi1ofqCvpbck92TbS5dkw7RmHHuWwtw9RCq4G8krcf6eVHtrxX9cMPX6kYSQVMtl7l/
	 ZjWVKrum/k6p+YBKkm7mTyEnl9LcJAMESJQeKK+kgb0K5gz5Jc0t8cDjQI1AT3hZB2Jmu
	 d8ws6HhBe9qpqtbcjQraQKeBh6DeNe2GB3YVfZuT3r5XnJbABbI70BX2XHjD3ZUgKS8EB
	 XUUB0R+4R+H3ZMmwbMrg4pIzKdSF8qRzgVMNSBbwW3lhw56O7PKKgx0cGq/t0HmaVYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=GDLyWkm5q0CQ2IZL/6MBZwP3NDHipMg5qGE30Bbjqxg=;
	b=uJPhpLzZ8SiXOD/dvXEotc13E1CZY4H+0uPuQwSmF5tgd8xNHWqZiZ/TiWF1Y0aukYP/
	 uonnj8B8GG8VyJLWgC3AB+KUrN31RRB6ZoUBpkCtjrVEpTxTzEj0TqoGhGFM8qrwAp99a
	 CpQ80xAXgUqXY4r/ShMvYu537TG+jJgbe3EjCuXOC7fs8BiioImKeb7eYfYXcE1M7x1FR
	 Zf7ZYirvOEPH3fd4pKWpIhlGHRtO8+nElW+USiGjgm/5Gnk+H/aN1VwlbW1snERveTiep
	 Bef2oMaCBJGkZu60vppI6Vz5+tC7Ci3DGYz4qjgbETfcxNWSybxVoRuVMYO6k0Uc/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GYS7Tf8c;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60155606A688
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 03:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60155606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GYS7Tf8c
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so738945eec.1
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 19:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786530; x=1797391330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GDLyWkm5q0CQ2IZL/6MBZwP3NDHipMg5qGE30Bbjqxg=;
        b=GYS7Tf8cK8/eINTXBgzkUZJ7erQmWWK44O2VTzyApXQ8ThY30DFRqJuNEfHeSu9aAM
         QsFtw97abUrft+67wyKSWHcQlckSGGXgwLPGihcTzoqVgHg+/WBnZgTcCrHBa5C9aKSb
         uu/uHEyl0tKL5XWYf1GewHsGyDI7PFqkBTgmfuoRZ13bMVPaD5iwgSmtaf7r5++5qca5
         MxpK6mKBjK8FUc+4kt5AlMp4pVUBs7cl5gno3NobDXf0zewh/oh7jEaj5RfnVTEFPUPx
         RH6Lclt6LI9BHNfanWtyq+dC2mb/4krTr/1qydlnuuCE7cphvmmwwpE5N1ZjwBAqwLtM
         yG5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786530; x=1797391330;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GDLyWkm5q0CQ2IZL/6MBZwP3NDHipMg5qGE30Bbjqxg=;
        b=BVvB7nNwL4T137BMBve2dB4jq6n7DxY1rI8Z+Ab8tR8b5rh4bHuViplF7cNGmEc+22
         XD/2BYA3PHHv4yZggDAPuqpyNK9JPl78Zg0wQ5Ij2AuYr7tadJYG8CTf/hNus0tQE/8h
         8qPS53ehchOM4oCRz68Cm3U7s67/h6LqgsHIbNrAJOiJPe4/B4RTQmK45fbgYmkFQmH+
         vnEIR5X+gTB7qmP46apb+/iJJY0UdYkXakhQYeI97I81oAAu0ZzuRQKPC7zPxLcj9qLm
         12fnZTuEwzH5DW/e0j3kzu2YWUk7tHBzalAZ14EuJ+8lSrgSzcbo2sGaUg8OlXoKUa7N
         jSiQ==
X-Forwarded-Encrypted: i=1; AL+hErF2OwWuecMNJ8/iYqJ2gkj/fo/qrF7AUQC0iw7tfGacdwgn2KwcgU472MIk2O9fztZFKtvYz9Bq@vger.kernel.org
X-Gm-Message-State: AB4q+uGLaCB6f5tyaA/7a7aXIIYyN/1XjizvuieELJ4MBIZwhDS5a60K
	4tTIG3J47mA3Yqjg1ZS9NwomyLElZpUJiBTL1mKawz4IAFfPKWd1lS1nqV93XMLgsnA=
X-Gm-Gg: AZFdTZftrxZAE7koJ2hGbbGcvxx/IgufTaRRMltMQz/BqqxHxIEQOzX6ROuUgl5ZAd6
	wsS3JJMEGSq7KMdZ+uYGJue9DCqrRBfa7fTK7iSk4vMlxKtsqCgnVIIpDwY2RvzFXFyCXwfEn99
	tXHFUl+q46QnB/VHPqIlVOx5bbX6B78nwKFxCKiVyePGPRbi76gmnTV4mCSuEK8b0nMZ5i4xnde
	kVps7RwDEqnPvrquhqT9qH3TNPzR70sjk1q8faJXnw0QlRv1bu+G5FBMzqy9kaZjetmLCfPwd/6
	d1kfs7c1M3lEpB2ijAnc+3vHIKoBwI43lS8yIXB7G7OU1gRx91uJjFsPZR+9dlE3RH/YftlfZ6A
	8Hct903wbd7MCaup17+ih5b3EqC6GocB+6by3g7xQ3Rp/lXahhf7tyNL1IPuPwEdk2G+Nr9SwTX
	CKCy9vQAA8WgxhFe3p4FJmDWNlLtlNtlr98OaYdhdTkjO7rNkmuNKmvL9YEpDLBNiDrZ1Jyi1Jh
	iB20wYiE0R93JEDclNKPxDlXY5mDeSOnR+n0S8JVVjEJqEYiVmCR7pdJ3h0+e+AyLUkn2KsAAtb
	Vcy//gsFD4tOh1y8ZDANDT/GLg3txUI/AHLcTO77HOKxYGSEBRsGNmTQ+MZz5FruACCFVYSxm8b
	1xV4ybajCzmwr8cBQFG2FW2BOJPvL8qXIPNicm/QlYSN5SsXVk181UZ24W5jC6QuZjnVXpQ==
X-Received: by 2002:a05:7300:ce85:b0:387:4409:ae3 with SMTP id 5a478bee46e88-389bc6054aamr1065153eec.39.1796786530510;
        Tue, 08 Dec 2026 19:22:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, 
 josef@toxicpanda.com, bvanassche@acm.org, cuitao@kylinos.cn, corbet@lwn.net, 
 skhan@linuxfoundation.org, rdunlap@infradead.org, cgroups@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120153939.81178-1-dennylin0707@gmail.com>
References: <20261120153939.81178-1-dennylin0707@gmail.com>
Subject: Re: [PATCH v3] blk-ioprio: check capabilities before promoting a
 cgroup to RT
Message-Id: <179678652865.15559.13968532848838888069.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:08 -0700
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


On Fri, 20 Nov 2026 15:39:39 +0000, Hungyu Lin wrote:
> ioprio_set() and the per-request I/O priority of aio and io_uring only
> hand out IOPRIO_CLASS_RT to tasks that have CAP_SYS_ADMIN or
> CAP_SYS_NICE. The io.prio.class cgroup attribute has no such check.
> Writing "promote-to-rt", or its alias "none-to-rt", to it changes the
> requests of the cgroup to the RT class.
> 
> The attribute exists in every cgroup that has the io controller enabled
> and it is not hierarchical. A user that got a cgroup delegated owns the
> files of the child cgroups it creates there, so it can create a child
> cgroup, move into it and write "promote-to-rt" to its io.prio.class.
> Its requests are then issued with IOPRIO_CLASS_RT although ioprio_set()
> fails with -EPERM for the same task, and mq-deadline dispatches them
> before the best-effort requests of everybody else.
> 
> [...]

Applied, thanks!

[1/1] blk-ioprio: check capabilities before promoting a cgroup to RT
      commit: 141669fbd4f6ae7f6923c31e621d77ad5a3c760b

Best regards,
-- 
Jens Axboe



