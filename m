Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515401;
	b=Kj2kRf/z9ogo7lhz7KqBwXFtnocA1ctYS0YQbvngM6Ll0sDCOoJa9Z0bspDh+9ZTLHg6
	 W3r/SXBUkO+bqk0EaMAzFlBTLxdDAiljH4CkKPub/RZyNDSsCwEErMSGXpG1tF6suIF+O
	 VinWQ2SXmAozPRnFO/ao1yxG8lNsmTWkmqFdDKoFwBjRqWFfqGH3RIT/j9/DDlMp7OlqN
	 ITbckD9ZG8dO2T88b2wtdWoNXAWG/N0R4AIvYDRMO3LxmX72EXu5JhZsv+qz6yBBQwdCx
	 mgzA7H1mpQC+eWO8I+A+6We82FebXvq+Vc9hdtXZy0U2M4PgtK6EWVj2bRDeERNHvAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ao0LkGYGEcS64zY9WY3ZR88hGtZ4OTyNgnSxtTZMvgM=;
	b=owZDszMqsLIGuBdoEYQybrHDAgPi29zoepexy1BSAoAeebNGN8gVpwwOSVEFphDcucAJ
	 9p9+66N8NrsufPgYpPzVWQzEjXaBkTiYG15DC2NXvn+w0TKiRaZvZQ7QaXSRmtN4moSAG
	 73pvQfNagOoqipUgX/ifOMHQet9kgLFfYDys32L0THX5dufVL1rCGoOhmg1b5fa6woPNk
	 0mESc3ihSeOnVDBGjCRK8BKRr/yTRkj6gsFW9at7Si14uPb/sUN8Vfreepl9pbXdL418n
	 Z3mGchYneN4lYv4KpF6kCvzpHn/igEoy2cOk7xMSZM3n6V81PWbJxeVwmRID6GxbLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OO5dXsOP;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70019606A330
	for <cgroups@vger.kernel.org>; Tue, 29 Dec 2026 03:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70019606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OO5dXsOP
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so1555469a12.0
        for <cgroups@vger.kernel.org>; Mon, 28 Dec 2026 19:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798515401; x=1799120201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ao0LkGYGEcS64zY9WY3ZR88hGtZ4OTyNgnSxtTZMvgM=;
        b=OO5dXsOPMPoA/IO7Z+/1dZ+KGxddFOtmVLuDBjnKMMupJs8yNQWYSGyEiPB4PEW8VU
         I7PLAobPQY7S4GW43Wo7V8ssBnNy1kUgUfAroB8nw/n2cQ+hJuki+5uo3NDGGtpHGU97
         2BmqaB92FAzWzL9dilsOf7Zb4+76m3fuhSVmcmdaF9i2nHsk1nDgAW0j2rI9Atnlb2fz
         SuaQfWOVm6pfU9uhGIU13Vl6aZF1ddWikE8ONWumsu0ynD40goS9dXmtQ9ACFuPTZR3I
         LyMpGlmWRTVYcUtkKE4R7izE5tEvF+XgVL2W+WeFNuGjvwiafhY+j4JRKhcp4ZWIzXr/
         3/qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515401; x=1799120201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ao0LkGYGEcS64zY9WY3ZR88hGtZ4OTyNgnSxtTZMvgM=;
        b=lieOFTqNmSEdIsUpLfLPetgxCv7DGxD/ZO0hZ3+tNvncu7zi3iEj4nSMmJHHi88ldo
         x1Bg2iirC+ydUd98vz2Qbgz40yY34oDzmVBsVbtCLRvw+7YodFiZf1G6Gm8wIZoJoR0R
         qMujkBWl6gWqNa0VOABLm3wLeaqFSRVZYtARMt3N3nok+aEVpsXNCmKsSf4PP7MmZsFI
         AbM2dFw6d6WYWFr29G4K4AJb2yVveJwePswTueIsVLBssN1Nro1veIHSrkni6nJ3S6i7
         6Yz0ZuJdlPGLQ2AlzyCb2p2hDYBS6wNXXqWZygRqNwLFXlCsBobxdJAPnXXhkICfkdh/
         syDg==
X-Forwarded-Encrypted: i=1; AL+hErFS19oftcTwBe1HSypOYGSgVFZsMiUptyp/8Kx4RpiCt4oX0KTSCX1wPy1nkM58ylJEIj1NHpyA@vger.kernel.org
X-Gm-Message-State: AB4q+uEEUBmJDDku+xE+wo9PdqHQ8xjzAM1K7s8Di2saC/EdfxN812Y1
	q4P2TKhEMuNtJ2qPqTAwKnodfBPppPbatmD61ZYMb0IHOcP9rNKXwo38
X-Gm-Gg: AZFdTZfmeDQxHvjKbx0rF9EZIe2vBqFeQV3l5lwTFinUVnKSwrU0NdvkJ1HqXw6QKLn
	7Mt9zBJvSc2IeIceHDQEA0+FPREieDPLe0qMaYY1yr3J3hd4YhmBbO1/RbmvK28oymNsigvWTv2
	9btHlKWPzhZuKYz5Ylx0DSJRXCYvJiSUhsgFpvo9w41IzalBnfULiKlIm1URQkZPfbxA99OMrX8
	LkuHI6lJdw9o3yoqrxZIVjI1UQiG4uPXuZA5IaizpnIzDWW24KlzZDp5LYL3kM0NH98zeHbBHU9
	nMQl5Ymcvo86jlPItEmjpgxOe2RLVYeVFhYdgGENhOTg/NvD26zcLlVoWcGiRYZV4KDrVKkrwi6
	datXEDu3qWAlCdk0HsnY+foyDpMog0fIrf0NkK1g2WfCW/yjI7eqdQf/8XEkpbR/vbFMmLINFIL
	qeeDqtgEuZ41i2OwCCYQRffMdLUudBtrtsROauH9h3QBlZc/7TJV1Jm95kUb/o3fiRNgvjd3xSG
	6+bgUNAeb9uOj07zLIvCE30cba7SkB5szWSm/jFurPLAAJoSM/BkkFv+rGX36WPASnz/6Au2bII
	qdxofBYwDwtR9wJ/jEwk+owaLfA4WDRjG7SoKT72M8tFnTOJOGjh9oTXMN6cbEk=
X-Received: by 2002:a17:90b:55c8:b0:3b9:bd48:3322 with SMTP id 98e67ed59e1d1-3bbbb6bdc45mr14123230a91.51.1798515400629;
        Mon, 28 Dec 2026 19:36:40 -0800 (PST)
Received: from DaejunLaptop.localdomain ([112.150.6.156])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm1312751a91.7.2026.12.28.19.36.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:36:40 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: daejun7.park@samsung.com,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Tejun Heo <tj@kernel.org>,
	=?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Joanne Koong <joannelkoong@gmail.com>,
	=?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>,
	Hao Jia <jiahao.kernel@gmail.com>,
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Subject: Re: [PATCH 1/2] mm: zswap: check memory.zswap.max again after writeback
Date: Tue, 29 Dec 2026 12:36:33 +0900
Message-ID: <20261229033633.1515190-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com>
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com> <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com> <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 23, 2026 at 09:34:11AM -0800, Yosry Ahmed wrote:
> What if shrink_memcg() just returned the number of freed entries? We
> can compare that to the number of pages in the folio to that, and only
> proceed if shrink_memcg() >= nr_pages. This should be much cheaper
> than checking the limit again. WDYT?

Thanks, that is simpler. v2 will do that. It avoids the second flush,
and single pages behave as they do today.

I had measured the same rule on this base before v1. With a limit of 16M
and pages that all compress about the same, the peaks match v1: 17.1M
for 2M folios and 16.1M for 128K folios.

> It is possible that the written back pages were more compressible than
> the incoming folio, but that was also the case with order-0 folios
> before. We can revisit if large folios exacerbate that problem. We can
> also try to shrink more than what shrink_memcg() does by default, but
> that would add synchronous work to this path which I am also skeptical
> about. So let's just do the simple thing for now.

Large folios do make that worse, mainly at 128K. With one node, one call
writes back at most 32 entries, which is what a 128K folio adds. So
storing one never lowers the number of entries, and usage grows when the
new pages compress worse.

I swapped out 2G with a limit of 16M. The first 1G has 128 random bytes
per page, the second 1G is all random. Peak usage, where "entry count"
is your suggestion:

                 base   entry count      v1
  128K folios    379M          379M   16.1M
  64K folios     190M          189M   16.1M
  4K pages      16.0M         16.0M   16.0M

The 64K case comes back to the limit. The 128K case is still at 379M at
the end. Usage also stays high after the limit is lowered from 256M to
64M, even when all pages compress about the same. After another 1G of
reclaim with 128K folios it is still 256M, as on base, while v1 brings
it down to 64M.

These are single runs of synthetic tests. I will do the simple thing in
v2 as you suggest and mention both cases there.

Best regards,
Daejun
