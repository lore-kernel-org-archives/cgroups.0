Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796782011;
	b=0P9I1NtWYyV4uy8FfA0vJoN2AATittknqyrf6/sJZ0i4LimgpdeqgvGcinRjB1942fKV
	 4aRz8JEXmSIzbd/6PG+j6FlIa5X48SpLsf3YUneg2I8NAoofDPW+h9svFaKcNiKWoQQzE
	 eEAwXiExpOSrWAUTXXr8mjbK/o7lb6Wdi3zSx5UpFg+ExtRi+lF1YN+59gLokoSse/cKV
	 B2uTCFq2iSlPLKtSqz7b0G2bPxqv7uI+Oq69AUuW3ZPEs9K0VIWxV9K7WI6c7GkNYC8Kr
	 TLE0D4/uvLC0ZYLNlIAtUKi7cKfqV+vqBR5ODWIfCCDaEcGmgXmVX8NVwNWkTKO+z4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4ACjfcX4MlbZvnm4j7Q7hx1RZO2IgV8vZX1bgk9cE1o=;
	b=eJkEJ29fE6uslZtRD/pJYXhhXGlCQRrFPf+gzlgwcpg1svy1tSnZX10e+1AsfN0VQmFw
	 dSj8suPtfMmo1tNDDtvnDDHou1YnpxydgiRHGlUKr4MJG2u+lzlgqt6sp2hedm6nreZnA
	 S0kEceQppyavxlSUn07STuzYAOkArGJcnNPkwm1yRpUAAw6BX0UZJ7LoDSYmLOZ/mjG1Z
	 GkFdgzHufZaVUPNtmsDugCf024u9RhbytVcwCWbdLtlguZW335WHCMIs2jvT4kbbFouNf
	 B+tDgsGf6ILuA+PLEiwARFH7jIwwQKPvGaI0sZu8KebZxWpYM1qBk70CXBGMpRziMmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PJVPgSY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F6F606A320
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 02:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F6F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJVPgSY/
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so275577f8f.1
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 18:06:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796782009; cv=none;
        d=google.com; s=arc-20260327;
        b=iFHyGxspfB9egnjgj4tFpbDegTDvDO19QHJktYfkt1ca55g501pvoKDch2b0KRxM3/
         VF+ZQeFCJYb2CoTbu1ml3491PupBbBvOgEOt939aiphzPiY1kl6D9Wg3sNvZNa1Y54PJ
         NKe9G7jDTwAd7DGZpF5h06adzOPFjsgW4W8UzoXd4mZhjjKuWIXIB96dPXIZg/JBCKFu
         zrdkk2oH/R73+a3UV/33MOc/fhiqnFZCkF1QmnHGFXUpmd8ATDON4Pw32Me40lQTTtkF
         N2v45HPnJapox5mb65ZivA7FC0X/ZRDmnlGNDLejzKTm5A1VKGmbQKNTk58mVmhyS1Pg
         T5hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4ACjfcX4MlbZvnm4j7Q7hx1RZO2IgV8vZX1bgk9cE1o=;
        fh=PTwMJddBw7H4/9WkSDcbewthuy24hGUojNoCG/1NVo8=;
        b=dqpnyP/Kgw27GPqyiXYxWQU14F4GR2Z96xPnMBD4LamFHVHh6Avs5XyArTpxE0txwM
         0/P6peeBF7bB45r2397bWTuoMAurV8RYY7vP7HYZjnsXWBzgNlzALEzkhMF13PDyQUqj
         YgHPRMB+dp6fIe7IaGfIaYXqmGwRP0mMAE7BJPO674ufxt8yrBOTYE8zWoHSJDuuGpBi
         e6KrQum+dunM9/Wr93p2NEHvqEl8FmteEHSujPebYMvgRD+xqWd9TpMIfwmqdsobzUO0
         WzkNLVOi4yKRDKGqYVIfhnyp9avS6tFXbHFBD449ZVQB0H9ZxvNyhyucyL4IIPmKSx23
         P4lA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782009; x=1797386809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4ACjfcX4MlbZvnm4j7Q7hx1RZO2IgV8vZX1bgk9cE1o=;
        b=PJVPgSY/nVxftOjIClnbc34tOEPv7g7iu23Ce6rd5E7z4CexXCfsseWcLxS2CNpnQE
         P3rB66bKpVp0Dw96hPIitxfITfw2dKYPMohRZnNJPsMPiYNS7rkF+TyCS8BTvyi2PQHC
         eLwD7RlFH0i463grs5fGf4tcg7Uwf/PVUAhZaIJw/Xy1QK2rYwgbA0e4pY3XUi73JyJX
         xRC9OUfotpOEIuIs2oO9iM53oxTkY6DthKxV18gAeRxqF7uj46G9z3D92Qz7tksaxyCD
         vpLs8b42bb+z5W8srZtKnoTJ9BZsOGQGBcBpGFy4vGSiMFdplGh/zAHqzmbJSMYHoJD/
         TluA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782009; x=1797386809;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ACjfcX4MlbZvnm4j7Q7hx1RZO2IgV8vZX1bgk9cE1o=;
        b=mpi9uXiSian3nFroEDBDc8hhQtJ3bHbCxPPf/eHy0DU+3ZAe9FaIrtR7+iRHwwmN+P
         anL6JT5nPFholRFgxzMZ/2Tj4Jwp8xaqYmgM9/TD3sKQr5dAgpQAB0rF3HJSQhxdBvmI
         /cRg9KyoIMVjrrKKqRDl1Olru/y1rhgyG7wCBCbwqRyIhLMlkrnmpyAxzF4yv1rsRL5o
         RqiOtKgtqQb8xCdct6jVP9u+U22mtvoEk77RqSQnW94BKLpsVNZ4zinnLK+Xtual9k1n
         BTlEVXiujcuGYYH8uMiMBBmp6vGnQcyAxm8bym+Cw7OKOMGfpApXQpWOr12UXZ0GatA/
         MrDQ==
X-Forwarded-Encrypted: i=1; AL+hErEAZsL0O5uiB+9ulrnHtcgFAS0IAI3RvE7RK5V7wlTXvLD1Byx3FDzQCrzCOgtupZzsG/7kyAEY@vger.kernel.org
X-Gm-Message-State: AB4q+uESkzOR29enrWMP/VtvnLO1TZvY6l/BS1WoUknl2qCtEyocY8GD
	poEQdd/gqSdLkP1W4qRuPoio/qSMqOh1DqfRLlUmldh+Dtocsrbi5RLz5BAtkgJ9ZWZXGXIuoDp
	Eh1aHPnbvTaLc3kfHgEH1qmeR3g0puyqQkh/KHcw=
X-Gm-Gg: AZFdTZfGuZ96n5O6305Q8+YFrfzLstUahIjnqGZ1o4n7P5hTM3uartTjwNaWCaCqwJ0
	A1CaE2DRmYzs3hHhd5kNGqXR28n2EPTxtcCIMbwvyNKxtigrpbeo9WHrT2Co19V4OnmVYoEz4Kq
	+ECvfry5aNGg11KTO5dtnz/GiyEZCJR7erhWegYYJZvHoBVmJvkhTV+Ft1Nb+vbp4vcCm4S2cOc
	6BRy48Q6yZTHWstKTDujd7mKTg6EwMzgKruUflBOQxfovKqdfktNZiK5b24vsAGwkmZRjOwRTF+
	5FmDvq0dwKitGrtAk5FbtemS2TSRynrYWZbaSyPdTuFLQCjEY6bXyFeLVnTj5fLazJ8LpboV/kh
	uesUjlKizUXFV3zzlYmR3dCZ/mYXQ7jrFZZ+XLJUvS6G2h02Som3SC+hR//uVubTpfRh1dMvKAS
	qUKh93Ihgo1lrgueLu7DO9qUEv+YPOlaXxZIi5K2Rzc1w3vfZgDm1q
X-Received: by 2002:a5d:5e08:0:b0:4a7:ed95:7c95 with SMTP id
 ffacd0b85a97d-4e04b2b844fmr2311020f8f.51.1796782009023; Tue, 08 Dec 2026
 18:06:49 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208222554.1468689-1-yosry@kernel.org>
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>
From: Nhat Pham <nphamcs@gmail.com>
Date: Wed, 9 Dec 2026 09:06:37 +0700
X-Gm-Features: Aa3M54rd0LKn_JVa48Q6LW_UTeX4ZjJdofzAphPCU5qGFe8WJy7-7nFFRuVfx9A
Message-ID: <CAKEwX=OORHiwB8RNXFYxPfbXVb_fqDYsW8cgt0ZOtmvh=LYcHQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: zswap: Rename mem_cgroup_zswap_writeback_enabled()
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> In preparation for adding a folio_*() variant, shorten the already long
> name by replacing the mem_cgroup_*() prefix with memcg_*().
>
> No functional change intended.
>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
