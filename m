Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141070;
	b=v32ZINX6B5C0MIPa71049zuUParFlUuCWo9o5N9lIrplcE1QD9GMnS1Dx3W+v4H1QPlg
	 EV2/Bnu71sZYLNGec2J83BNfGGkaEaycMRvAJgmKX37mJwwow/74LLdz3jdHIoTGorr4S
	 AGfNIegjJUtHoC5KMtDCCDljsNim+RytmbIKiWJOKtwwp+gmvv/fTr+MvU5dZ6DLtAgz2
	 irLokw5de3eYm9nVn6kMaZl1zdTPeDEDU3WEho/1x59o0/7G1bGmTzd1ilsNpxt+MBnUK
	 CllMGA1qhCrhS9VWGA9Hj9MBEXGbIDYM6Bx8f0CfGJ1PfI0tonN8MLsD1Uyzu5y+TOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141070;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=HZw2Wd8JllBzCASnidjw+5DPscujHT9SzLcFW80l7Bw=;
	b=XesXVZTJJtBTQtIyNnNmPfaJFlg4CeI9y7gx76XIaRVXXsbSjNmspNzVUar2AhMSMbsW
	 e7p8OzdqZX+nTEA2WNuaCgxu9RkaL33+dIUkbV5Y8dTZihKzkC1vVha5FJV+JWw/jwoFY
	 jMbmaNRz2mam9a2WhhamRrX4E/Fic7PPsNvKWTsw70hmoQusp0ig5EQMlafbwyJj750D5
	 Crax0I+r/20dMHAXACZ2M2NMG0Y+KRufEcHaaWwRWletmetbBOJgVjixYTEdqj4b0dNcs
	 In6hVl8XGU8QE4C4XTJNf0tyWXhy+yFM2iUZBdjR2SR6KKcJekxJf05z8Emg/ZGjCSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EztUZ/7F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96020606A31A;
	Tue,  1 Dec 2026 16:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EztUZ/7F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AAE91F00893;
	Tue,  1 Dec 2026 16:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796141070;
	bh=HZw2Wd8JllBzCASnidjw+5DPscujHT9SzLcFW80l7Bw=;
	h=From:Subject:Date:To:Cc;
	b=EztUZ/7F+G8UdWdBw9/5vF3wfnKVF0gHNxshwmoor+XDd7HM6F5gnMl3SieUWsKfv
	 jIX+RuyF7kpVuCtD2TMyB+jHPZ1rNtdMAgpq52c41SFrM+gZPiHWNUZ5MHQwOHhDo+
	 bxshxcQwBxtvojHeOtlcJYA5hd4FgiFuJP0+FgcqkxTmRgPvKuZeC/+9iDHcFH0Jq5
	 jwBsebTZx1l0JlCOL/TaXTKmI0nekxXIkn59tEEXjpKOxRWrVIIHLhh4zYPmqKm/n4
	 AZcWYkkJJ0arm905p0DkjEe40CHJEbgF9RSFVS++EV8z8uI0ZUiYkMOpPYa87iOAjw
	 R/q/RnXAkyNFw==
From: "Harry Yoo (Meta)" <harry@kernel.org>
Subject: [PATCH 0/2] page_alloc,memcg: add myself as reviewer
Date: Tue, 01 Dec 2026 16:04:17 +0000
Message-Id: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAHwDmsC/yWN2wrDIBBEfyXscxdUJIX+SunDqmtiMRrU3gj59
 5r28QxzZjaoXAJXuAwbFH6GGnLqIE8D2JnSxBhcZ1BCjVIJieQcLp/K0SNVJDwkfnFBnwu2mXG
 lLlGM2VLrEaXe58VOaI3Whmk8Oy2g76+FfXj/vq+3P9eHubNtxyHs+xccV8q0nQAAAA==
X-Change-ID: 20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-cb44bea67d40
To: Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Muchun Song <muchun.song@linux.dev>, linux-mm@kvack.org, 
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
 "Harry Yoo (Meta)" <harry@kernel.org>
X-Mailer: b4 0.16.0

Looks like I have decent amount of interest (both personally, and at
work) and some grasp of the page allocator and the cgroup memory
controller.

Let me add myself as a reviewer to help reduce the burden of reviewing
them. I'm pretty sure I can't review everything as my capacity could
easily be saturated but guess I should to keep trying ;-)

b4 prep --check complains that I didn't write proper commit descriptions
but frankly I don't have much to add in the changelog, sorry about that.

Thanks!

---
Harry Yoo (Meta) (2):
      MAINTAINERS: add myself as reviewer for the page allocator
      MAINTAINERS: add myself as reviewer for memcg

 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)
---
base-commit: d2e5fd43304200927d92c50ffa8bbe8420753f88
change-id: 20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-cb44bea67d40

Best regards,
--  
Cheers,
Harry / Hyeonggon

