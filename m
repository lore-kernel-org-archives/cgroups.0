Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551498;
	b=VGvIwXlyS692BAULjqS3OSDc9wKWMh3BCXlASD5dhfFdW124FOQTtYFbonV3xTfSXP9z
	 5Vr6p493jBuRXmx7jxURRf0YlCuOstYKeDtatSKtAh7HA3vroMdlhiUlEF/fqZOP7znw1
	 ShpvFpc3z1+7JNXBNd+LnJ2y9Sc3cZJ19g0+KBd1ll/UrSiSBdUhjVtfqSnmW9PZacbij
	 QhObyPJqu1zb/oUvvspDA6HalUIUXBuT4Mca1DRHmiZzBeGbG7fXaNGx4xnmIRIVCnJyx
	 mvMiOS8B4XD30uUPgA0JIJJJY4NiLbhqp3AqW3N77SDtwvUc0YiAR4lLP+2d/phKBhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T0Gq0nqDOVuWQXaihuaLzO1qBeh6wpVKyYYcbovRJLQ=;
	b=kzAJP0NOsxvbr7urcTmImxY+2d9tL+cyG0Xk/6U600YSc4vMlCZkrPGQj3vY6wdFAzfR
	 hqKYPA3wA1OhRDwD1BMtg2DTvkUZ1eMPPmjcYsoifev7cpRTtaY9kDvNBwgJVLPnnIemk
	 SdAl5Z79aOuyydUJ46+oIoCqJHFhZJP/iQI0AolKe2dsMR5AaTTYrQGd6m40+8kM+0ewX
	 /HsFboWga8uHREYZ2V6JHrJc8126YBjDL1YhdfEQ3VsIoSgV8B8Mx/mIto9ISP4C0qyC5
	 GHqSq7ruhDtNMYMafcvhpOM9nOVQY1O0hDwxVAqMbpBAvF/qvVcdmyuLyytTCsqGLYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0595ZIje;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0CF606A334
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 10:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0CF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0595ZIje
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f01f296937so17692305ad.3
        for <cgroups@vger.kernel.org>; Sun, 06 Dec 2026 02:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551497; x=1797156297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T0Gq0nqDOVuWQXaihuaLzO1qBeh6wpVKyYYcbovRJLQ=;
        b=0595ZIje7YGiV7+RJsKF5h9BAHeZv9RDc0cMEc2QMA8quj52bnK+afHBs6bCvZHu5g
         kVFTy7diqnho5yeR+g+wSv3ESe/Way/uCNJAXNoRA14fcfG6cPdZXCBWu8zs3VK6tHCA
         Gq8tuqEn5tTSmFRMEowl+583a+uYEVQ8niXUfp4EGRfzq6w35AIDKEdz0bDUl3tQGXeY
         dVLWOERzRcXWHxfEx8E3DYfeY8KhZmBwSbK/Wgg4v+Hos4LsTbhXH5tPzpyEtJDHM2Pw
         v6pjBLARrH/gtKNszfxpdiIJuKvq06vj+da8YeqFvh3qOYjH4arxQCU9bmZeqJrkeTLO
         ernA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551497; x=1797156297;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0Gq0nqDOVuWQXaihuaLzO1qBeh6wpVKyYYcbovRJLQ=;
        b=FSPWWQceRyNG65QXUvhjKoAi7PwqqiyWXtC6E0uD36sVnpVhpp2OqDANHfwLsV+wYE
         udK4s3LjdeCjyG+pYyne7XRHuueDdWRRCnrhPrTjYSbF6U0mWKx69svCl4rv4diq1lY3
         4IOuy7/MRDApqVMQ8NSRl7gSaKjO4ZvxtKNXnRG+OhM8D0ssfT8IXwnm4TGxp/b2IL8+
         ly73Mfg4hzt59sQhKNDXXirX6NlpusIZ0Ne1qUvogQNe2rMGd7hKQQqGHlVBkXyvojwh
         dAYHvjq92NWz0IGFlRaaEq3AhFQZW+t2ZbA40AM7Dd/D160M5dzt+DXKjM2X0jWcEJdv
         WN6w==
X-Forwarded-Encrypted: i=1; AL+hErEzG1eF3dcEeMKzZxzju+yIMo5gbO/faOq8dar2XSbQ740duU/SU/VWV21PYYkefa4MRqENRMxR@vger.kernel.org
X-Gm-Message-State: AB4q+uEGW6ZKqizw/fAxKP9i2lR/9iIagtfuLQ3vBYL/goHeT0p5tcUE
	/ryHmgyIA0MMwEsyzL+Zy7+tZgDK2WPNWfU6HQj93/L+jGcWgC1Q5pNS
X-Gm-Gg: AZFdTZeI9JV1JYzbKX1ulFfwB95lEFjLkUrEYnaP3O5s8ghUu7rtodE9khiV72yE8YB
	qYhosFQlB6oEMZ59wqzuL4NgJE/fhwWs5NBGuM+myEtDg8bMJBIL3Oa29amae/4/Bp+oxws8kb3
	wg+wmajrOcIBWrT2ulGUpDZrtxZsRuN6uLIC6XzgGemD+tLmDkY3mtExvFAl+4EtlGVG5/+Bc9Z
	jUq6rnJ/a2DKCgeRdL7mQOAHLjEOHsMzLvITNg54w43OpaGMLndXoY40f7SgClUAIwx/KGrH3lZ
	Rjz+NwwuysWDdA7zvG6eQoIFTQcO8kK2YChXXcLg9LefT2Kc6lAVmRsWH/zBEIbm2kpbhQuEUaV
	0uo6a/cyqM4YT+uSQGSqJIBBRie6bDdawm4QMIoUpt0tW8AZslcQu2HJIjW2CKEz9vjaKffdY68
	p8/WlI8W/SIu6SHOZ2vjOTDbsoBUwAGb3pIMs2Us1949EvabNXoospyoJ6Kkm7Qb3Jcbilxi+kt
	jd9XIqS5Bm+fOoumeN1aTGxBJyvUjwY8icucPIRLnAAxcZSdgUdSsvrkuLbG6IBIlWwDl5o5gFh
	RZXSKiZa69PItnUNAXYyku6Aoteoq9nM7JCu6lIlVxghtfqgScOWy3eknN4mqCuP/WR1pdbvzWK
	AMvIcqBI=
X-Received: by 2002:a17:903:370b:b0:2eb:4a05:4b4b with SMTP id d9443c01a7336-2f1ba1f0d80mr78888355ad.49.1796551497091;
        Sun, 06 Dec 2026 02:04:57 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.12])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f92b3sm35924905ad.21.2026.12.06.02.04.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 02:04:56 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Ben Gardon <bgardon@google.com>,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
Date: Sun,  6 Dec 2026 18:04:48 +0800
Message-ID: <179655145461.76477.1081548912221408111@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com>
References: <20261202210415.517651-1-bgardon@google.com> <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com> <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com> <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Ben and Alexei,

The watermark policy would be useful to us too. We're working on
protecting latency-sensitive workloads that share a machine with batch
jobs. We want to shed batch work before those workloads stall.
Being able to configure the watermark and identify eligible cgroups
would let us try the same policy with our workload layout.

I'd like to test a batch leaf and a latency-sensitive sibling under a
parent with memory.oom.group enabled. With the two-stage approach you
discussed, would you declare the OOM on the batch leaf so that fallback
selection and group killing stay within that subtree?

I'd be happy to review the watermark policy and help write a selftest.
I'd start with one eligible task in the batch leaf. If it stays there,
the proactive request should kill it and leave the sibling alone. If it
exits between selection and handling, the sibling should still survive.
If it moves into the sibling instead, both the moved task and the
sibling's original task should survive. I'd test ordinary allocation OOM
separately so its normal fallback is exercised independently.

Thanks,
Lian Wang
