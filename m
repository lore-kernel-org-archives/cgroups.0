Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023790;
	b=JDEMQPDc3zJ0GVkDq1H0f7Clu0nQ4X3aqSjH1YyRKFR4/0tVCcoYhCW4oKWiGx9AzFka
	 jSj4aY3TOXpAo9NzFDCvydsBPFJBz5tmJuF4jwhOnih8FP/eqm2vbwua4R2E/rPKDlE0N
	 3uWGH6lPtSZKXXaz16FCW9b7iOxrhMWmH60uWDdud7oEwT0DQVlzZsJEwQNtmwq7TWs6h
	 KkFk2a0htaKyoDTvkUrluzFGwYBxH8tubixQrBkpHy32ejD0sz/g4K5x2z9UfbJP/RKro
	 AnA9aTG8OKXvRCrlDfV53rUkqdz9ME2OBaWyLfMUuVI/6OL6kw/MoAvXD0/73djzwwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=qskFByXSFmjb4WeA3czfNicDxd3v/Jg3non74DTBEs0=;
	b=Tt/zkMOtgHEYk/OdJaIEG9S0Y4J9XwYxVMQ2gKzZ7ReGbWt87L7PPJxYiSk+4zPv7K0M
	 51NpGymSAR78jlLfhkr65kx08jIENxGqP8Rqk7XCl/TRnV8+wk862Tvnm3+wMxhaEruT4
	 o5YksHJ33Uwca5qBcDllzu02MfOEG+u3QfYDdtJUFbrWT0Dwm+P+dQ8D2L3efsY5uOd/n
	 0/3VeCp2zWziZRJRq5E9Ey6a6xGOcc7rWME9KO+GfsQE5WLraN3sK2T0gMoZJEty/Ug4A
	 U509FFYdtDBHJETpsay9ialqr9DWDuWrEvykpOYGk73IAArFEHkCXQWUfobePUEISKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lr92gxQU;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB37A606A31D
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 21:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB37A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lr92gxQU
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso1906772c88.0
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 13:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023789; x=1797628589; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qskFByXSFmjb4WeA3czfNicDxd3v/Jg3non74DTBEs0=;
        b=lr92gxQUP/G94Ri2Bms1MiUOfsJCDw3xX4mvdUv81DSdcH4ouy8YpLdzZIBoTHMiBb
         Rh8rkdRjcoEq85woXDnjE6+DDwfCrK4STXrVO5uuUIb/M31au7QvhB3xqa0YR07JpcpF
         isbpxfn263Xx1C33jLkBAchYd2optVj/EdmWq6kZkDt8SiT+q/gskG31TRiRCEtBdH/R
         milMrfSGv4e5kRaiAcKpELdy2EkMa8XsuJtrll2BDahXTCqkpnCsk48gu9x3zbaJFhbT
         3kzk8Fs+8rMQRoSPMrKvEA0DvIsvYiLURp3qOsRs54pTvO58Vzt7X5Jz19uw9HUo8xGs
         8jKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023789; x=1797628589;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qskFByXSFmjb4WeA3czfNicDxd3v/Jg3non74DTBEs0=;
        b=A1OLGoln8OcF+7wyDd2NNhpPMAoPgfDLVXPw67xzHT8TQjBnL4LTYP49CI29Fk633K
         Z/AD3gjEW8lx/mWkvIgJzdfGIkdSq0SuBLoT9kkkPmUTIlS5WHXvoxkSZntCb5nhMH73
         i98XajyKPj7VF0LQL+EN7pAVpj9dvRvGig+WUQKQfyX9nFIDN3ouHpfEEOz7jt7YDpDr
         /5g/GKtEKXcQZmrC8cUFlbkDXacsIJq9zXTIDld64R+F52jJ0gzyweGafwaJ3GlS0m6G
         fxKOkuxcLv1a5KC19L4QJdU1NDhUtH3YbK2sOVo/qBYRxGaxAfxjz9SycZigXH/uv+VL
         wx8Q==
X-Forwarded-Encrypted: i=1; AL+hErFvi2RXBvoMmwE8xoEAG4B9W/PKG9Vz534mXInZNjNY2B/M0A7Af2zyE+JJO23bqLcaYPxwb3hz@vger.kernel.org
X-Gm-Message-State: APuU4Z+61nMfD1vrIYY3IXV0IH2iGwrrUP9MK8N/mzmYtZTzzDXAgbeW
	u1zwu1fqxsFj4Ow4pTo9I2IDVLMWrJY8Dq29Ui8LxGJW/3+j/PIeWHI0gOwi65SxfAs=
X-Gm-Gg: AZFdTZdizo1953Alkp/OqC0OlPtAX1apgHfReQR3WJSGpKJJMn/7RJ30NJIcYsOKdSF
	P8jTcIu0Ysv9debICv9ar8gIhULuIWHS8WnJ/zGL5AMXt/8rehyHYYMkoeGmYD8TbwTSxmq3mAX
	peYZtCyCps9GZ4hu6DVuGBGBhEumS4s/XcyGad49WS8ji0oWhwMBv/N5n57oMqAcHKI/jRSpfUg
	0hAGL68jflbDQ5ltAKssW+WFlx8xSnbZqn3CNgudr0GSEsUsKrO/0Oomr3JbD7RN8nm7SlglXzY
	noFPHkOLTcWpgWwSdwGttgcNCE/OMsWOxRsXZtZ643Bn0iFt2dW3m7nDx1Zr13KF3G8ACmXEIGQ
	x2cpYCwm5x7b8C8/3pPnWcXSRk+IsqUaG3I4J6rpIbqPbaQOXxpbyUc2H+LEdeWmU04mluqTj3P
	hGg4ozfHZjIoZt1xthQnkK4ZZ9T22lGyK/IzivgU4GmMlrLJh5vJYsza07d16ooKiPB3Nbx/V9r
	+TQPWSQWx4DujWuOQO+/H++mq/Sf1f46rlFNepoOMiXKsfDrfpcxP/whcHB85QsTkoSy3nLOl6Z
	Qn5JnJWryNhWY25QAkHeLqeLMs/KzTMRP6BAD+szj8zCQQv43QBWy+PbGfQqg3yyHEvSid6jkB+
	2C6/ae4IuPHFOMWis7O1Hg5YVNNhPpx8Vv5ig3xCK9jD6yDIf
X-Received: by 2002:a05:701b:4206:10b0:1b2:559b:67ed with SMTP id a92af1059eb24-1b614dd9ef9mr3137215c88.26.1797023788839;
        Fri, 11 Dec 2026 13:16:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204e5279sm874808c88.10.2026.12.11.13.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:16:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tejun Heo <tj@kernel.org>, Fengnan Chang <changfengnan@bytedance.com>
Cc: Yu Kuai <yukuai@fygo.io>, Christoph Hellwig <hch@lst.de>, 
 Christian Brauner <brauner@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>, 
 "Paul E. McKenney" <paulmck@kernel.org>, linux-block@vger.kernel.org, 
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>
In-Reply-To: <cover.1796907506.git.changfengnan@bytedance.com>
References: <cover.1796907506.git.changfengnan@bytedance.com>
Subject: Re: [PATCH v2 0/4] blk-cgroup: reduce the per-bio cost of
 BLK_CGROUP=y
Message-Id: <179702378616.371922.491548391777059267.b4-ty@b4>
Date: Fri, 11 Dec 2026 14:16:26 -0700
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


On Thu, 10 Dec 2026 13:18:14 +0000, Fengnan Chang wrote:
> Since commit 7693e1350b06 ("memcg: make MEMCG select BLK_CGROUP"),
> BLK_CGROUP=y is on in every MEMCG=y build with BLOCK=y.  On single-CPU
> io_uring 4K random reads, BLK_CGROUP=n gets up to ~12% more IOPS in a
> non-root cgroup and up to ~7% more in the root cgroup (root-only;
> 2.4-5.9% with active cgroups) than BLK_CGROUP=y.  This series reduces
> that overhead both when only the root blkcg exists and when non-root
> blkcgs are active.
> 
> [...]

Applied, thanks!

[1/4] blk-cgroup: skip bio association until a non-root blkcg is created
      commit: f35d17334448869148db62e8dbd78220698416f5
[2/4] blk-cgroup: unify bio blkg lookup into a single RCU path
      commit: a1d4406472c248afebf01b8c12ac2451a1c1f930
[3/4] blk-cgroup: update the blkg lookup hint from the I/O path
      commit: f3fa588da2a2f773ae5e37490fd6d013b0912512
[4/4] block: check request adjacency before blk_rq_merge_ok()
      commit: 5705367ccee679a30c5b85e9981766afb08f82fa

Best regards,
-- 
Jens Axboe



