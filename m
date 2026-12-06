Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571635;
	b=VswdJ8HUoWr+1cD/4/H7Ng9PaADD1vuhdlWko0f1l2aRoLGsC6n2fB6TIAcf9UwUNu6d
	 z5SEyco3J+6KY1Tro7vNlONL2uLPW9Dbhyx92hKHCx05IX6OWdHKhFk1ZUelAvGz+ofEV
	 NRHFZBeLAAXDrGM2LVSonD1KjrimPpkEbW7nPYX8MDGsnKs8NMf+/DV0OiotZMkRE4cyy
	 kvwvxPi9giJHQ3G4EF6IKnES833tVr1D7XgH82kb0aM9V97xFYAG4p4KkjWhQXc3gENBR
	 QJ6O3DeF5mOiJp+wPORABuhcbwdugoi9fWILD/LTZU2NPjU82oF41vULnR2Dm45GX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iP8TadhpdJf190gtinJBfENDccGYBlyL/KVEiP/VtQY=;
	b=fMNkigXpFpdHE2J4GTeMSFafhSrxNQMBTlMP29Jx0omN55Fpc0S/I+/GBIsq73jKDp9v
	 DhSeP+60P4wl3qORu5u7s7O5R5Inm13wllR1FjbOT30EOWC0ECwamEIRcRycbqwxrIQ+l
	 JkAYj+pPJy4yAgmcAEMzbd/aygEk/lqb7VHPE2IRi1brK0oEq/4KIcJ1inzjVbtIBiOsR
	 dXd50Coq1aNHPt9GNjM1Nw55HfAlzSP42EWVWPSTYC8oONzsEhHoyi+svbxPPl3TEKZze
	 XcltaJtOco4COsY2FF+mN5mueuZzgHVF2okQJlmi+NAjZ12Rhc7IzdqurWhGTIxXLhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b="kCREvz/3";
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A377606A321
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 15:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A377606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=kCREvz/3
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b0d126f631so19682117b3.2
        for <cgroups@vger.kernel.org>; Sun, 06 Dec 2026 07:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796571634; x=1797176434; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iP8TadhpdJf190gtinJBfENDccGYBlyL/KVEiP/VtQY=;
        b=kCREvz/36J/7mmUbuiyKZzjuCMq8MwaeuuSia9mUW5SKUN/1YGBNDyAyoaQCco6wmP
         NgZ9nlSfEMr9zhb4GrpxF+qTDX4EJvLkFzj1ZkJkLTf/uk8Mmrsbj59ycwTqn+MCydyH
         qqcL/BLSOI3RIK6W1HIazsAHtBD+VBnUFPjHmGb3a+GPHAGL4Z0S4JuDui1Yvx8cTIFl
         hHl3PbpIQQZZ/a4LyOmlx+/l0RlJqESh0rTu00h57cmqtZmrHl4PFL1dW2gcBjFvM3gP
         5f71coxiqAo5FH6A7b5QcODrKLHoMIOD3Wmw3pQmYbX6U1QyD2WQdg488U8UJwSt/SL9
         iXag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571634; x=1797176434;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iP8TadhpdJf190gtinJBfENDccGYBlyL/KVEiP/VtQY=;
        b=FhTh6rQIS22/TpLGQIe77Wd+/IImKKj+HaIzMubmGrUsq4bQpW0LQsw3ZnXPFIaOGJ
         zUgFR8dbkK0D7whIAuIsChbMk9ijz0/CYgOJP1ncN/98gc9Bwvn+2Yb69LRyokfAX3g+
         K3d7PrPBWCkGPpEvFF8wTclbInsvQlRWN2nevVlBwvV82vdsYfgFb4w+DBq01eJACh49
         dXsA5ceQYndLO4lrUonvtDttBLwp51vCWR6Aajb6QIJ8EmZnok7xyk8u9P4PyDnkMSiD
         bUK2li5/GvIO097k8CywmCsQV7rE8S1Tt0fgphK0PUTgIp+yPaaW8oMdiP7z2G3hR2Wr
         KBDA==
X-Forwarded-Encrypted: i=1; AL+hErG2ZJWnvWfC6KFsf5RdA781g19ot+Piwd2bmnxl5hOukD/oJeD8HmQU2EZqL63mkXpzQlpelNuO@vger.kernel.org
X-Gm-Message-State: AB4q+uFEj0dusCuF1PPL7eJgnobY12acpNPiKgio4nbd/9TSFYnBENC0
	pWtxopJDJwFA82YLZK0JGlDXfSrYZ/k2awrjS1XINpTCnHrNMkRX9XalufymXST0VVc=
X-Gm-Gg: AZFdTZeQlzvSFX7a79s63f/x1WTjH4FE3iV/A1ft60/K0iLcBqfmhSGbm2eT9WsMPYt
	kVyaQIsWce8XLQp39P9NGy4aw37GzVLWCzEoNYvePIAAtcb3QMGQV2lzHUHAeUwWlAhYyRuuhPD
	PJGpMXTkdusuSBUCMDhAmqe0o+z15nI27xNb2gdB2k6rxO7RpLU4SwDYg/XCJJoXsOdLxM0UxRu
	YOscG+gKwYntQg4lkia9xl7qmFmtG18GkimT4DQCJvpC1lFNcdTMRFQD95POq7oeonCjMhp4WNn
	NLghs7W987qTTBS8E61hHwRbEWoddtGXrurrnHAibt4Eb+giRfk+ae3dlff4WN9FhtPu5wUpE0C
	XndTtvVxRxIUhEojC3pcN6GyJb6hvJ2RbnaiODS7MV86ClsQ3jvowik6ku7ys6rsFrxbUWIvB6C
	oZtiYs1h0YI83oeeHTyCPqffzpgiieAfgLpju9pdd0xQkjd2nH4khAUhSkpkZQjH0UNDy2UGzXV
	a66Br0AgM6wi0RW/g+frcYiEcFFvy0/hPNTJrOGFCDtH2nN/dFmYsaR3Qh+/o0geGgrYGZJ9reU
	geTFNKEZib1b962eIOASz4fBTw==
X-Received: by 2002:a05:690c:650e:b0:8b4:d6ad:563e with SMTP id 00721157ae682-8b660d963dfmr36823357b3.52.1796571634299;
        Sun, 06 Dec 2026 07:40:34 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d5c3desm34121597b3.23.2026.12.06.07.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:40:33 -0800 (PST)
Date: Sun, 6 Dec 2026 10:40:32 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/2] MAINTAINERS: add myself as reviewer for memcg
Message-ID: <axWB8KvF1Ym1Mp5_@cmpxchg.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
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
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>

On Tue, Dec 01, 2026 at 04:04:19PM +0000, Harry Yoo (Meta) wrote:
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

Acked-by: Johannes Weiner <hannes@cmpxchg.org>
