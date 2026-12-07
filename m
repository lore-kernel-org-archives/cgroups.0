Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796668807;
	b=lgFlYeIHVmft7mYEynUjw0Ys4S9IBLFXF2i4QJpu2iHrdN+c9S271ww6PsGRcStdDaWE
	 dV6n6Py3F5aojFhSKDZ5KizcAGO7Tu1rOb/Yy1222PB9W7NGi/SMtNzlkl3lHe4VpnQZA
	 O7dsbgY4wfAp4VqXfKOmV4Uj+QSLkmVJD8iJd1Vw9M4BcGAz7wEzhNBf+BGto7xDuHocR
	 3EopZim7AhTOZcbnY4sDmYEyHF2XuhOrp4/VxgZBTL/DVO2WiedQpr0d6e95jLYhzwBJn
	 Zs1ok0zLmrgE7zM2TLW7/KCV/iV3p90cFskGybshLu2d51Qf0QwPuCXFm6mSAyDbGyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=l7rb2rhkMSmJYUG5j8tsZkfFWqPkqYyp703XaQZAsZE=;
	b=mQ7W+lduUmDHcchW5MUhrc1pPkAEOn8SP9wcdbZuLV2enWEQ9oByHJH8jeMlRr7aRVkZ
	 g7Hpb/hA6ZTVre8KbiUZcQTOBaOn23cAWIEqgF5E2T30J3RpCjohyp+MhSC75u0yEe00H
	 0HrLd+c6noPaOcEln7COW+ZoSTGdPV4/m+K4T9B+F5U7oaf2Fal61lVqkMp8ocx87jpbI
	 PlgHNul20auCsVR968xIz9t1m0l6M3DqJpQDhapLfYbPYO90RYqNpbovhAoITKNX/8S7w
	 Yt/UFGXkntp5nOKRSH+Ezk1DSSYSvJUCb+vo8YJDthUPU1g04R7t2V2PAIaV3gzNa8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lMexx1yg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882D4606A31D
	for <cgroups@vger.kernel.org>; Mon,  7 Dec 2026 18:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lMexx1yg
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa5103so2400718f8f.2
        for <cgroups@vger.kernel.org>; Mon, 07 Dec 2026 10:40:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796668806; cv=none;
        d=google.com; s=arc-20260327;
        b=iYoPdVVYD/zsMkSpj0quTfltcAvLdREleftnOokDupomAkWHB7xZZ/7UTwMClH2H45
         w+h6qQUO7EJnQOsmxXhsVg6wqF1rEQt3C7KyBPhifcjx6mVnsD2M9Av+TM1AjecB+1Yb
         8mMkddklQkP7cZLuPK0N/JzX6KOeM4/NXciSY/NkBL0O+Y5xZfOerpUoD1hG9jCAL3wL
         d26AskoAiF7Izkj0YpFMkMrRODpzssm7GzgvQQ9q7xL/KNI41G6V5of8HVouCpQ7V77i
         5kETTs0HkpGXjyjxmJngJTsLCjZ/XPOWj5tE2Eqn/U11KMx4bI6wtoNDX5+Pb63L+42y
         qwdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l7rb2rhkMSmJYUG5j8tsZkfFWqPkqYyp703XaQZAsZE=;
        fh=AqyPVbGUNKKz6ZE1Tgqbof7ZA+1iJDqNEr3sFEhM6lc=;
        b=eGy+O69A7kKSHM3yBWzjnod+sglz5/HkH49NbHS9pPCyhMOZOxGVD7ZagygKyX82ut
         ql9GwMB2+agoVu+RO316iXa1JsFTeGSxmt18EA7BdDnqhly7puB9WxNERrZec1+Jlro4
         DBuKaEivDh2XcEYv0le9GVVrwlnmS7V9EyOMtK6WU/z21a7W59xyisnJ3D6TT6MbR47Y
         qvwiNaYiErMEYLUMXrI5KAxeec8WLP0/7OfP8/Tjp8eR2ljgGC0a8HNC3RLEKyVYCtd3
         ZSdDtKPQqCgZUNO6ZRh/vgldZx5PJTS5+STQLsu1YH4gPw3prhtwtuWXu0jhbTXsc1Jk
         bXbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796668806; x=1797273606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l7rb2rhkMSmJYUG5j8tsZkfFWqPkqYyp703XaQZAsZE=;
        b=lMexx1ygvWQfHGTKvIPNc1IjpslfnZ0VZFXIOjLzGqSp5tXmpcltmI4i0QzBCcyrro
         IRgZxzQUv+iN5bghTgOF/3eWqXFqmUjfdqCJwo17hR7epZ6TUWoumtDhm9GKVme3kdAK
         Ghx5nLiVoMyz7mU27UNf7zNGbNa4SevZIh/2xM+/I+lIJzIQQkIXwTnbVdEgt7Q+38Uu
         BM2MQKE2t+Zp1ssY47TimGgp6H4+1iIBQQFkWLhgArKgutG3zAaNBg9cYGNN02en4PyX
         O3YzON9xL4ZH6QKYkLob/75agf7fCjwaHvET1EOo101zeV1FsmeSdhOPYovACvSIUoyN
         UWbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668806; x=1797273606;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l7rb2rhkMSmJYUG5j8tsZkfFWqPkqYyp703XaQZAsZE=;
        b=QHWGNnJPMdUQyr4+TXMSrMFWoFs1MMd+Nl2XaZ2vlL4vro9mVGrbnp1+2zEsd9EE70
         GA9+jYCwONj0f9XxLa0FRWTIuvq50ISRxAdX3f6b6YxNNgJ+SRbOCVytXn6jhHeN9qUE
         oWxBYCEMECCd/HbFDhGHv4Cp7niwpe7W6V3NqT8dBuH/t6kG6p1+BgdFmurXPEm3jHnx
         9f6uRlEfNYuPy7H71Kfvzfbvayjh0QV3SOnOg6o4bVqbhDUgILC41bj2v6xl02DqioN5
         QJfRcCCdPswJCCjx49nA9AjkZfataz6yaUekU8bpZsWt4SuCZCnIWAitiaGD9cjV2yuf
         wtdA==
X-Forwarded-Encrypted: i=1; AL+hErHJLrOOMiEgzmjGYmL2dGh8/tfBMSoWJYd3rYvIat2cZqAtjN/Q7nCd83j9JfUy12Dyh+kukztu@vger.kernel.org
X-Gm-Message-State: AB4q+uFtrke20DUQA9JDIadd0lRh0KZK22ZUYHfRxP+ezBTjwmLwUue3
	s7w2kGY49r1OG5/T6dw50baHfKlklDZ8Xvbam/ga1PCg1Io1goEitcAWVigvjsj132GcEmMCRMt
	N0d68iYqY6Q0JX6OtSkgdKZ6IcW69z5GrX4n15nuj
X-Gm-Gg: AZFdTZe6vxr4qD5HfK/EA9J0cLaNPquKh1qFwbaqR7lweYpki5RSUUh62HWeYzriMTo
	GQpZJvcTxV1DSVK1d4vNOOzUhsG7Y91j6OV6Ve+KnsiBEek/l6IcVEBK/0QmXdh+y7Ek4CTpF/Z
	3EsO54qT09eEP4/xQ23+iZpq7oecp2NFYHq6GbkxgN0ltHF7TPuWF8dVq1x18sCbcuetHL7/y50
	MZSszsHl8C6laK03ykTE5yDURmEMiMdhtlDHHGrge03bcRJcPBPwYv9iuW6Rbuj8SVTKPtHpO6z
	s4GWKUkMDGatOY/94KWCFFFdGvsa/PGqOAjujGJmYQXF9VD6+iYZ2YVYM492bwgyyFliEn3PEl0
	ZeN9YdDyLnXFzC/8EciiqNIv1/HF+jhtYiCdSHg==
X-Received: by 2002:a05:6000:2886:b0:4a8:dbbd:69ab with SMTP id
 ffacd0b85a97d-4d1e851dad2mr23121417f8f.27.1796668805292; Mon, 07 Dec 2026
 10:40:05 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
 <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com> <179655145461.76477.1081548912221408111@gmail.com>
In-Reply-To: <179655145461.76477.1081548912221408111@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Mon, 7 Dec 2026 10:39:53 -0800
X-Gm-Features: Aa3M54pLSSJVXF8kkc-vUqp1okGrYmTr-TUDyzEKSdUREzaFfi3IauFggO0iX2A
Message-ID: <CANgfPd_m5XYR+sM4TMEioqHjGqKafH-84UMuf0yf-LovYf+KQw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
To: Lian Wang <lianux.mm@gmail.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 2:04=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wrot=
e:
>
> Hi Ben and Alexei,
>
> The watermark policy would be useful to us too. We're working on
> protecting latency-sensitive workloads that share a machine with batch
> jobs. We want to shed batch work before those workloads stall.
> Being able to configure the watermark and identify eligible cgroups
> would let us try the same policy with our workload layout.

Thank you for the interest. I will include a free memory watermark
policy in the next version of the series.

>
> I'd like to test a batch leaf and a latency-sensitive sibling under a
> parent with memory.oom.group enabled. With the two-stage approach you
> discussed, would you declare the OOM on the batch leaf so that fallback
> selection and group killing stay within that subtree?
>
> I'd be happy to review the watermark policy and help write a selftest.
> I'd start with one eligible task in the batch leaf. If it stays there,
> the proactive request should kill it and leave the sibling alone. If it
> exits between selection and handling, the sibling should still survive.
> If it moves into the sibling instead, both the moved task and the
> sibling's original task should survive. I'd test ordinary allocation OOM
> separately so its normal fallback is exercised independently.
>
> Thanks,
> Lian Wang
