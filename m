Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786529;
	b=NnUwZPj4/C6esvl32ZSS1HIYXamTF7RPPgkdzvB/+htBq5fbWaUHeUk/MsltUoRwYUSs
	 bqsXWiDAvtDPvhYZhyz+A/MAbGZFuIfVnNE4i6LRfq5mKXox6UxDviogvz9jw1q7sW4I4
	 Eovb9WCJ82rlpwqszHTxfD1/mUBql5syLZ5l03UobqQD9IZ+auHeLsKsCmXLcnWQsDuU7
	 fie9av6I6NukTiKkyRdnZNE7Y/1Ta+uakRaTnkyn8DOVdagqsk4/odI58LLmA1aAK4c92
	 v++VJ2zNyiPfXDWAGoyc5KyJRcK4qr5RiSU+n128qtsPLnHEJy36jrNJSTBi7xU42BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=7NX19tZ5qifC/bNWNp4+hQSj6Lw/SxJ9pwqtRTHUxQo=;
	b=XNsVGzXgIp1Cui285fBLg9Zr/IHe3tPr3b/sShE8m5JONKPcIWvnnhnuoA2CmksJxWdk
	 7UFGWgVzKTP1GhmqEHkPeTb7Kgf+cTPF9GaOD2SjeC4TYiniknX+rFv/RuZdxmdus9LWV
	 ZCuMmt73zK1Mw4zmGlBeiqNew95Xr9gWwaaiv6FVh8sww95PZJDIhxo94BzuF0+Kd8IwE
	 2gvTOGoVZdbue0xqN78fvO+TgtT/+UEJJTwknUfm/8qhrnFlsskmnKY3tnExrm3xqlWMv
	 TpmVFhAbI2rnZxgiWhz5jOX0vMWDrB3ISexmv4NBJKWCCBwoqKi+mqyJ4IeChYgedNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AOpbQ3Ho;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723BF606A33F
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 03:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723BF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AOpbQ3Ho
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso654910eec.1
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 19:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786529; x=1797391329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NX19tZ5qifC/bNWNp4+hQSj6Lw/SxJ9pwqtRTHUxQo=;
        b=AOpbQ3Ho1KP2v26WLldwo6BjDlNzCb7CGmC+Bof3Ic8vEHOHM9LxG8iZ2d9LMUMB86
         Od7k72klxmp2THIqijcVGqYltN2NPq4LO5rY8Wi+tTkcs1k7TT+Q8mS6tzEn6q3JrmbX
         xX0XBPnf/9STmAa2AEjGMFmxsgtj+Y8725WaTCRn9Dm4gHGFf5VhgZ+BllDgULFAG+mZ
         fVzOUvJgP3sMvLtO36YvX935MX2L4aBVCC/dSi8qj0rwnPRSjzgpyiHR5t2KTZ/Mdamm
         xPgTidmf81P9YDSw7bOTM8qY3oGx41z8jqlvRgG2Lez600wMoOmBK35obR20Pf0xRIOb
         TX0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786529; x=1797391329;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7NX19tZ5qifC/bNWNp4+hQSj6Lw/SxJ9pwqtRTHUxQo=;
        b=0h+ltJxZH8lElIqGdqQNM5/y+S0iQNuwd8GwMXkfQEOL3gw7TL3QohTME0ovWc16h+
         zq+lVegwhPGhIP9W/JVmEMORUg8cqypphy5YIZG2QCGCjqYWIR7Tr9p0HYgZzia582jF
         Q91ig/nDcqOsEos6g03XXZW1cpXoRJqBiq8P0Aaz2K9+tql+UxGATJBDVHFiOHkpa/j2
         TlRjLvyxKe+bACoIPaq5tfrIQZwxpPzPmm6J7lo8aJdb0CGvSbqmKRWVopF8/LRLZ8dc
         VddoeAD4Zv+yPqnrZFaZAn64i7CU5xjz2Ez6W6tfItDy2NXh6RSLFkkjTVYYdVNHz5Xk
         U3NA==
X-Gm-Message-State: AB4q+uEY1dW/uwob/OoCoMlew7ILANl+7Dk3YiSoiS3zXeEzl7bdgMNF
	7pSrtVnt4NRxQPlfhN2XTh+C/sBqwbm2QnJsNC9shjbMXmg+5SID2fsSV93DnAbMKms=
X-Gm-Gg: AZFdTZeaM4/ZpF80EzFgtbPAxk1ErJ1h5ob2u/Fvjyb1cs/B9ANyamkXGKluEtbhFFd
	vXh/dJ8Bn8W7Gh1CaBPkyY5snx9qu+zxfBrYWTaECX4bgpe0sWBmInzb2bi8lsCEopPT7NyYdzH
	+LxcUwCXQOl2O4yAEy8NExAu94H5v3IyklcnLlPLsJMXf+3GRk0Ue1smit/af2KXKQ59XdFRGfh
	u+Tx5h+Gda1zDP4/KdQf7+Zag3W/flLzzw4Il1VqCqyGtMP3CMuytljvful2OoVpzGHvpkpoFXE
	Dwq3UFW3hhB8eH901iW1rYABMhjgPxUECeHCkDWPiMtWV7b9UR10fcCYGyh0ipIgLMsIrTx0e/V
	0aeH3q0Ix5v/mZYO515WJW0ViuiD5ZStzg3IqpkEJtOY6GUvs0NRgGe3gM8mAovO+r+E8VPhUGp
	kuqkHB1oafJVQwdv79chKdE0hPFITJsOs36oI66VewX3QR2LiiwbewSJ6Z7P6VMac/XbFEX12i0
	f6fJPhVpSCA6OU69F6D/G+RDluC7/jQQM2AAwLyzbE1cYrGxThbg+MFHyBTKgkR/pgMo2zjxjY1
	9KLMZ0ug9kWj6FHgYysbweIYpYLkyfEwP/G8anj3y9YXXtA9UaDF8mnJJfi9sVoBk97ohppjI/W
	xhBnx/tnAKLjAHvNoYZp6gVDI0MOqX9pHA1Pe9FWUB99xrW7KTw==
X-Received: by 2002:a05:693c:41d1:10b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389bc389b98mr1300239eec.16.1796786528489;
        Tue, 08 Dec 2026 19:22:08 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:08 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Gui-Dong Han <hanguidong02@gmail.com>
Cc: cgroups@vger.kernel.org, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jia-Ju Bai <baijiaju1990@gmail.com>
In-Reply-To: <20261206150222.1382977-1-hanguidong02@gmail.com>
References: <20261206150222.1382977-1-hanguidong02@gmail.com>
Subject: Re: [PATCH v2] blk-cgroup: document benign race between use_delay
 and delay_nsec
Message-Id: <179678652772.15559.2578383387644213496.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:07 -0700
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


On Sun, 06 Dec 2026 23:02:22 +0800, Gui-Dong Han wrote:
> blkcg_set_delay() sets use_delay before updating delay_nsec and without
> memory barriers against blkcg_maybe_throttle_blkg(). Document that
> observing the two fields out of sync is harmless because throttling is
> approximate.

Applied, thanks!

[1/1] blk-cgroup: document benign race between use_delay and delay_nsec
      commit: 6266125b0cbad55cff820b99b880d47d51e4ea8a

Best regards,
-- 
Jens Axboe



