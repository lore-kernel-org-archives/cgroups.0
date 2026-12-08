Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731474;
	b=c47DaGzfG9X02d+CETC2YYmLK+5gZcygYwYWRTITiHjp0lO6LwlngHueZq2LZu7VM4z8
	 UmZXXo7Wb56fTpymj5Ema68K1JMZb913IkjbbX2fUGJzpD0DcYVoH6qiT031RM5N+PGJi
	 SiqT/VLrXTI4sjiMxAp2WRT45y/f0kFPiyW6kSA3PlL5jCxZuiKyBNBJFgfJVUeXBZaVE
	 cos0/cqqGGneEq3KWKurNrKgdjdm58wSFXWmnLT9g+TAn+cIdg4cxwPMwzMMkpEPf42Jo
	 mZdl2CBNTwAaTdqyo1kQcX8JtfnJlmhkpGqx5pecLycF0pCpADGOeTTVJGqCHYJOy1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+6tsbtEiAvzJ69Kn3+PEyR8k9V+9KE8ObQMaMSpXTkU=;
	b=36W2bpn8k12yZrsRMBmdfMlw0nucRgg1uJ1eB31WL/bIMDfH8Uj5meYPqTeNzvMor2uk
	 9Ke60D0brmheOZdowSgIXJC9W6wsiZa6R5GC1TseRjMQwboIlOD9DOSBhNJYtMCUumhZp
	 RSR9MYjolR57BmoCq1XbqZE9t3724EQly1jyv+C7y16INd97vs7SzFIMd6lCsncAxdMZj
	 oF6igTInTf4BlEB79tEA51MY4nv3JooE4pgqBDpg2ZMbnLCs7HOLTAcwUuT+mjKA3Gf1+
	 OwIn1cfDSZ25gvHWqSktmkZzld4DxnlJuEwFD2PEXOVTrs53sSuOZvNdL2xuIv4XUJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVtUr7Pq;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C60606A32D
	for <cgroups@vger.kernel.org>; Tue,  8 Dec 2026 12:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C60606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVtUr7Pq
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so37382205e9.2
        for <cgroups@vger.kernel.org>; Tue, 08 Dec 2026 04:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796731472; x=1797336272; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+6tsbtEiAvzJ69Kn3+PEyR8k9V+9KE8ObQMaMSpXTkU=;
        b=mVtUr7PqpWgucK3fCIwGd7TA3g0cEeocvOIgBcBbIRbgnNkWmn8S4IDISxSIfmJZvE
         rYe/EF1hNY+dVB8/68/1c8ubxg4bAwFRtlnCIn1dh1B+vlpIRVilphMU5s3ZMqnNvjNZ
         2PIgllBkH4cqBOsCDEtLcY979RkJjvBtPLYNijNPoQirtiIQILhbspGsH9vHticAYAMi
         HRwxXV5CeUvxsiob6kjDyHu63w9KWha+dvKgA3BsNm6fCHuLAw+mqCoEE0WMV4yFsapV
         ul3P/AEQcFcJV11GQhzMm5BMDE2fD5/E7mFwh/CxN5am3ZelWC06HBQcEqFvroJEuYrD
         QrsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731472; x=1797336272;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+6tsbtEiAvzJ69Kn3+PEyR8k9V+9KE8ObQMaMSpXTkU=;
        b=pL8OMP+lcoodRC5TRsm8US07GOsKuHiwtg1PWi4utZmz9GXyZXb14epO3eNH8BlGPm
         19jfak6QpOTHEdPxwvr5HmbE97mh7F0bjl2ywtiRM+nXD26kGDGdCzIV35l79bFhlWJJ
         UndRM8UY4QNSljty7DKskDMVNHrSNwRsAHb1jOab7jgffe7POabNR/zAJeUwLs7siZEn
         zPG8/CPqG4wmTiN3QE6ogwv6rJZ920PEuVhWFh9qeNJ450XAv5QY2GmXUpNShvRR+tZ7
         yeEMEge4ZVTo0hZQ6W9kptdDFPqWgXJSOLm+0VNsD/zvA2ZLCFVztH8JxdkbjaScaSQ5
         iyRQ==
X-Forwarded-Encrypted: i=1; AL+hErGa1ScGYTNR924cdAtd+0y7DEGA4XSgqkuSKZDfNM3JL7zGumTGdzJFObXaoRwUhuQvlnnSS8u+@vger.kernel.org
X-Gm-Message-State: APuU4Z/B4SycK/psbolz6RBy078SjgEAQzyDfz6krAf5SvUY4OTP/4Dc
	lHHaqBfblhdLYozAwh3yKTLPY9adsSHyFcwEhJZcVQSIIhzeFeyZup1k
X-Gm-Gg: AZFdTZcVtwwHMO3QT3bfZFpFyy9uJlcyxskSrDd5krRjl02gphQLrJblHIFNaGlm4E/
	1bUIHXIW+a4Xlu4MptQFTsEauZq4kJX+T+PHg66g0wIAGAabhTLX/3ovN+Nj9dH/0A9xVMkDJSm
	xzNzK53XGVvv9vJRoTb99fXHI6SQIKchyTRdKc8CORGfE4z9t76zrGjvhCb9naojFm8jioLAkf2
	BQhf/2lYYzwV7dKPWqAG159Gv1ZSGj2D90vZ2eJxu7GrmeeaF82oP1+G4MZwL23KgKH8HoJibrE
	vtgUkur3iMCXfCyfOT5VbaWL0+rz8ITUBwaDMClDDIjrvhtaj24KuOeaqtcxPSo/6fClwY024NF
	CJbxNE2SpoivFwdrm4tLOBiZ3nh4Qeuu9P7hI0aAYsjJZimDZM/hJq3kywSPLjT+ugmiA3llCOF
	jJzMZRK+EoCs8C+HotodVpxJHtLolokJWowkVULhKmnJ+oiwp1bd3FplwYKc0H5tqSup1yyxErl
	Gp79Dwfc9SrlcZRfiCTsqUXfVeT3Zl2rApJaXtKiEU422i6JXoQ65FHo/zFxS4JUYbeW0Kb1eXA
	IhBg9+QgTKBZi5W0t3EgsHZLDhzYxNBpGptPqR6pF0PbJcnwe+asvoyzodyLz9sVMNIc
X-Received: by 2002:a05:600c:630a:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bbeb8b91d1mr270732485e9.24.1796731472056;
        Tue, 08 Dec 2026 04:04:32 -0800 (PST)
Received: from lima-fedora ([185.184.13.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm75008825e9.10.2026.12.08.04.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:04:31 -0800 (PST)
Date: Tue, 8 Dec 2026 13:04:29 +0100
From: Mihail Mihov <mihovmihailp@gmail.com>
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Peter Zijlstra <peterz@infradead.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, mingo@kernel.org, longman@redhat.com, chenridong@huaweicloud.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, jstultz@google.com, qyousef@layalina.io, 
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] core scheduling latency with idle load
Message-ID: <axfvE38cSESrMvtc@lima-fedora>
References: <20260605105513.354837583@infradead.org>
 <20260605124052.227463677@infradead.org>
 <avt_mdiPQ5gwAisa@lima-fedora>
 <add0d6ee-c28d-4274-b8d1-58638abac47a@amd.com>
 <741c53b8-b0bf-4d5f-9cbf-3a94fd5b6abe@leemhuis.info>
 <20261207144704.GR2668564@noisy.programming.kicks-ass.net>
 <62eceff0-a653-4511-b87a-6df547c78ef5@amd.com>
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
In-Reply-To: <62eceff0-a653-4511-b87a-6df547c78ef5@amd.com>

Hi Prateek,

On Tue, Dec 08, 2026 at 09:34:23AM +0530, K Prateek Nayak wrote:
>  /*
>   * se_fi_update - Update the cfs_rq->zero_vruntime_fi in a CFS hierarchy if needed.
>   */
> -static void se_fi_update(const struct sched_entity *se, unsigned int fi_seq,
> -			 bool forceidle)
> +static void cfs_rq_fi_update(struct cfs_rq *cfs_rq, unsigned int fi_seq, bool forceidle)

The comment above the function still uses the old name,
se_fi_update(), and "in a CFS hierarchy". In cfs_prio_less() the comment
also mentions se_fi_update().

Thanks,
Mihail
