Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797737587;
	b=t84ns4H1VTDYAVOIKykVWGSvWZw/tXQ06OxqhcEfD4G8xHioS9ipdAfVyvONswxHkcRi
	 ZxLWGsxQRv3BPc4+B6MdsTID5SS8AsJf6XrlUSvqrWFxc3w2bpBIdfFA64CMBJBa93VUP
	 mEtNUVC66gtPt5VUsX+mpn5EqpzIXt+lQzX5oSjzjeWx8yIdue3vntCcqoAIIWxiTK/I2
	 XDqECLfdAYVSZ6BsbGpX9n+3K+BrNsx75lj1gmrDNTlqxIe8eGk1OlBXPp7CiAfZ+PQ5p
	 wt3a3lRHI2CJUIBy6+l8MzaWEQ91o/WgBcHF+5JRyUe/HPRI+ttRAD2rAjD8KdKaWFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797737587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aFTkjoAZ4Vz0v26oKncjxFnmIXiXqRj9XvOhnTXBcCc=;
	b=bE1eDia1jI0K1AebbWpLe5JPiLZ8+duGpM9mjPmYILatkUVc7I9yyrB5M9Mp0XHRdyfE
	 oYqGiUeQJcypXyi6esy1Ubcihptri+zE2d53HMARKFuug+UeVxs0mSv2IRocss8iZALBv
	 9CXf0svp/8fuEOMNeYahfsxIB3a/xdnqMA3IryhH7zRj3lVyoR+lyZono1mu12tR9pwM8
	 OrgfDtMw8p5m/r/j4YOSua1c/ONG/4SMX619QUEHYNtxM8W6LcyFRT1CUHuht9QF1Mn9O
	 0tJ2XFSkypUOwbx47wrMqM2rzmztLjbAn3eCh44H0phdTQRhREkdYgKWR49IMcfCl1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNPM6LwE;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79ED0606A325
	for <cgroups@vger.kernel.org>; Sun, 20 Dec 2026 03:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79ED0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNPM6LwE
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-3117f9b9e64so98710eec.0
        for <cgroups@vger.kernel.org>; Sat, 19 Dec 2026 19:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797737586; x=1798342386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aFTkjoAZ4Vz0v26oKncjxFnmIXiXqRj9XvOhnTXBcCc=;
        b=yNPM6LwEN+U9RJvdSt1ZLVh/gegqAjC8l9VFI7tSO6dDTbODNhn4ANPzNXlQu+Dqii
         EQ/YZhb0odvqKn/BU9bI+Ye29+rv2PCTixmjhaSd1u/wj9rU32UlOrt8n15G4UlrjEAh
         Xfk54STUk27+oR2nGntQLfybwQrgsQ/gSOJ9eixzE+rdGmSw1ke+VlG2D72WnmnT+S9k
         lzJv4zSJ0SZ821rEkKmW/KadULU/kLmgV+YaihaSQVGnYfXNmBNv2m7FBTtMEyqNJPXX
         n9a3JJi04kZm5ejBoJ7AxQvwAifDxuo3+E36wNlBqe8/5F/aLhnl1vSkb5gFSc94DUjV
         QE9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797737586; x=1798342386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aFTkjoAZ4Vz0v26oKncjxFnmIXiXqRj9XvOhnTXBcCc=;
        b=I3dFDRe8GOCCgCKsQ/MA5ygMb/ZK6eCtF/6ivEnrdOM1bRNL9lOUry1iUYigH3jTdI
         /r8iod7FLOMHeTaaCowbMNzVov+V1gprOnTNYaaW63Sj1vgx+0KXG6aEpav1VVZO1daR
         eumDB8m4MCdwvfmHr4EDvIvrTrs1KQ2sloEzf9vj2mpTMEbyuwxjz8E07pDOGtkbPOSb
         ip0Tn/2DF9rdNxkjb2cMiq76uUJSlWXuQAC0K++dW4QZmJHpcZ6rN/5WfUE0bDxtPnJr
         ui3wDIdCea3N32w1SsH8INcgmzKKecG0BzuLlHDWl/J5mbi2zcphhlpXaZF+jkW9vk49
         xNbw==
X-Forwarded-Encrypted: i=1; AL+hErF2oeoSE33CQZ3acxeFOC/3Dn0EU5w0IyV6AoLQt8cP23DWm1BPZRIwpfV0qXAFEqekQSYnCf1q@vger.kernel.org
X-Gm-Message-State: AB4q+uEeuBEGefM4lzJiFsOTJOf7/Kwvfa1iKFi4e3hOAGWLwYhqvO2u
	bIciEIDqatRMlGLwHQpagBgzMR5kjYTSbGDFgvS9iKY/UzGE06f7W7tp
X-Gm-Gg: AZFdTZc0SLLrgL13l5RyqZa9nSOJOOHGVoLWBWCV7VqS5HsuiIsJiU5yKn879jKOg2P
	2rSXcNRk+wgGsl1VpdJpPTIc8rYazNRvxWQ5KdU6TJArDCuBV1kss2NA/dgVyjityR4YLwZRoVR
	/D5MqIOYHlfKhtfuKYykJ0Ap6aR+gq5mc8Ep17S/oJUs42vY9849gMzcLkGLZ0ccTqMvTP9xe/H
	SsJpQ7C/ZJNvRKvSgQGgs6uPWOdZfPMaFC0pYhkA/H2A4Ga7tr7F8M/6U9xVzDcieWrEcDNSvUJ
	ZJ9vsC/wcxg1D5YXYLkKr+DK5U1QY+I+JdwKUdVVG5kPBmLQokI5libMEAtdehFTzBjMLkU/3x9
	UmfecxdF4ybXo6ezV7qpIyYOqXitoq8o4IhA4udOE9SACqABsAqKGjoOjckzorINf6xkDWpnDLQ
	xWY0d2106aFb2rdC2ag+9P2mvIylwuRyJxPXB8tIZL25jocMU13XODFEpCcfNRYBiqlynFM0SIU
	sf59kflJI5UVhsJxPejGHW+5DquaAq06G5fEmIEcrz4S0uxf6zu5TGDjN1zpFO9qHBhUWil3JzZ
	Rk3+spqCp3T5xXwFQlALD6h74ktwrJ9RRRDmFrWH8k/H4Bu3sv1+mwzDF9xei5iOuW9zVleuw+6
	mV2FHrH9GPib83Yi6TIpIC9hROib++mO+cQ==
X-Received: by 2002:a05:701a:cbda:20b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1c14ecb3a41mr3564184c88.3.1797737586345;
        Sat, 19 Dec 2026 19:33:06 -0800 (PST)
Received: from mac (ec2-13-212-93-132.ap-southeast-1.compute.amazonaws.com. [13.212.93.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm11026171c88.9.2026.12.19.19.33.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 19:33:05 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Dmitry Rokosov <ddrokosov@salutedevices.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] samples/cgroup: report sock_throttled events in memcg_event_listener
Date: Sun, 20 Dec 2026 11:32:51 +0800
Message-ID: <20261220033251.37546-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The kernel added sock_throttled to memory.events to count socket
throttling under memcg memory pressure. The sample stops reading
after oom_group_kill, so when only sock_throttled changes it gets
a notification but reports no new events.

Include sock_throttled in the initial output and report its deltas.
Compare only the counters actually read so that an older kernel with
no sock_throttled line neither exposes an uninitialized value nor
prints a counter it does not support.

Tested on arm64 Linux with a live memory.events file and inotify
replay of six- and seven-counter files, including isolated changes
to sock_throttled and high and an extra unknown trailing counter.
On an arm64 QEMU guest with zram swap and loopback TCP traffic, the
listener reported the same final sock_throttled value as memory.events
after lowering memory.max to 32 MiB.

AI assistance: OpenAI Codex identified the missing counter, prepared
the change and changelog, and wrote and ran the tests.

Fixes: d929525c2e30 ("memcg: net: track network throttling due to memcg memory pressure")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 samples/cgroup/memcg_event_listener.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/samples/cgroup/memcg_event_listener.c b/samples/cgroup/memcg_event_listener.c
index a74ad2d1f..5176ef8bb 100644
--- a/samples/cgroup/memcg_event_listener.c
+++ b/samples/cgroup/memcg_event_listener.c
@@ -37,6 +37,8 @@ struct memcg_counters {
 	long oom;
 	long oom_kill;
 	long oom_group_kill;
+	long sock_throttled;
+	bool has_sock_throttled;
 };
 
 struct memcg_events {
@@ -55,6 +57,8 @@ static void print_memcg_counters(const struct memcg_counters *counters)
 	printf("\toom: %ld\n", counters->oom);
 	printf("\toom_kill: %ld\n", counters->oom_kill);
 	printf("\toom_group_kill: %ld\n", counters->oom_group_kill);
+	if (counters->has_sock_throttled)
+		printf("\tsock_throttled: %ld\n", counters->sock_throttled);
 }
 
 static int get_memcg_counter(char *line, const char *name, long *counter)
@@ -98,7 +102,7 @@ static int get_memcg_counter(char *line, const char *name, long *counter)
 static int read_memcg_events(struct memcg_events *events, bool show_diff)
 {
 	FILE *fp = fopen(events->path, "re");
-	size_t i;
+	size_t i, nr_read;
 	int ret = 0;
 	bool any_new_events = false;
 	char *line = NULL;
@@ -140,6 +144,11 @@ static int read_memcg_events(struct memcg_events *events, bool show_diff)
 			.new = &new_counters.oom_group_kill,
 			.old = &counters->oom_group_kill,
 		},
+		{
+			.name = "sock_throttled",
+			.new = &new_counters.sock_throttled,
+			.old = &counters->sock_throttled,
+		},
 	};
 
 	if (!fp) {
@@ -171,7 +180,10 @@ static int read_memcg_events(struct memcg_events *events, bool show_diff)
 		}
 	}
 
-	for (i = 0; i < ARRAY_SIZE(map); ++i) {
+	/* Older kernels may omit trailing counters. */
+	nr_read = i;
+	counters->has_sock_throttled = nr_read == ARRAY_SIZE(map);
+	for (i = 0; i < nr_read; ++i) {
 		long diff;
 
 		if (*map[i].new > *map[i].old) {

base-commit: c7b0cdea4a9603ab15e096a16bb15e75fab692b1
-- 
2.50.1 (Apple Git-155)

