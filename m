Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310254;
	b=p3Tn0uuTFCVTD4nLNUUzIJDG+GbaSLVfevn5/Wer5iv2OLAzhxNo+yRHO1qFixNVPLL5
	 TByC9Jlm2sSPoFRn70AKJUHRveOUTOdiWcpg9BpfN8PVnV+LYpaurSK9TAY/wClITe/w/
	 Knj9eVMgFmKyrL6dqIf4K20Q5enAa41unsn0DZHr7NAX1UekrgwCiWvp25GPomRBALodU
	 wilbReC8OuQgF6zOWlA7wzavP0sjPa8TuC72eIx61djPilh6feCoVKgPHvRm9P4H2scTE
	 JatJJt+NWgcxSGGzMkXR5wHIE7OxqBY3Evo6A4/p1yHwwAIcTTGHKmBAVb/YRC+umug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310254;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5KytoTvkWLnM7TNyJfwrElo2UvJPzWDRAHpU2bLx3Yk=;
	b=vJflvtLkZzDpPSVUxiQn27vSVJKqXwKoyxU5azUIor5TSwNP96ifV5IXx32D753RpTN/
	 4TPpqalM2qVMXqoby1aRdJo5P8bKWQBQOpPU8Il5NKJRXUq6OWect/MJQ1NA++CCS4Mz5
	 D0cb63tkB81/vcfzCN//fu7ynlPPI+1LNI073w2YEXWgOAnEel3fgGR9etiuWKXkNnmDC
	 m8ahg4Vbkz7i+ivmL0G5sv1ujlPbpcBNr+MwIbkUYp8SXAp7eeJnW6CZdIPknUqSnYkEG
	 AerT8T78KrEEQuR+ZYrgm2A1vRujEpPdg8fQE7TVe/ZjDTnfD37QDHIwZ5zHb1REaeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Xv/2Y6r/";
	arc=none smtp.remote-ip=91.218.175.76
Received: from mta0.migadu.com (out-76.mta0.migadu.com [91.218.175.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBE3606AC5D
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 15:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EBE3606AC5D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Xv/2Y6r/
X-Envelope-To: cgroups@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=5xRYp01W2HSkj0QJYEwtJzfVbLQyl6Om0N3cZVN6IkY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796310251; v=1; x=1796915051;
 b=Xv/2Y6r/et8ib2SfoVPIUR2YgimhsjKE6PXj5WuwKRA4IOBLL+uCLbPtxYkFud2MwR6ypto5
 TiAm61sFqtuUGWkssCOJC2nsckESO0AvytRT6oXL14FCrtSqrUvIpDcfcQ+lEVO8LciXO13Ex7J
 Ame0XlLZSK24DgnqXkadaKQw=
X-Envelope-To: cgroups@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bba3f96e46581c2f;
	Thu, 03 Dec 2026 15:04:10 +0000
X-Mizu-Trace-ID: bba3f96e46581c2f
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: tj@kernel.org,
	josef@toxicopanda.com,
	axboe@kernel.dk,
	ast@kernel.org,
	alexei.starovoitov@gmail.com
Cc: cgroups@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	andrii@kernel.org,
	eddyz87@gmail.com,
	daniel@iogearbox.net,
	linux-kselftest@vger.kernel.org,
	cui.tao@linux.dev,
	cuitao@kylinos.cn,
	ameryhung@gmail.com
Subject: [PATCH v15 4/4] docs: cgroup-v2: document the iocost BPF cost model attachment
Date: Thu,  3 Dec 2026 23:03:38 +0800
Message-ID: <20261203150338.2625598-5-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203150338.2625598-1-cui.tao@linux.dev>
References: <20261203150338.2625598-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

Document the BPF cost model attachment in the io.cost.model section
of the cgroup v2 documentation: attaching an iocost_model_ops
struct_ops to a device by its major:minor, the model=bpf readback
while attached (ctrl keeps describing the coefficients), the builtin
model coming back on detach, and ctrl writes never selecting a model.

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
 Documentation/admin-guide/cgroup-v2.rst | 56 +++++++++++++++++++++----
 1 file changed, 48 insertions(+), 8 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 2f792ff29425..a3fafbea9657 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -2056,8 +2056,9 @@ IO Interface Files
 	currently implements "io.weight" proportional control.  Lines
 	are keyed by $MAJ:$MIN device numbers and not ordered.  The
 	line for a given device is populated on the first write for
-	the device on "io.cost.qos" or "io.cost.model".  The following
-	nested keys are defined.
+	the device on "io.cost.qos" or "io.cost.model", or when a BPF
+	cost model is attached to it.  The following nested keys are
+	defined.
 
 	  ======	=====================================
 	  enable	Weight-based control enable
@@ -2111,13 +2112,50 @@ IO Interface Files
 	implements "io.weight" proportional control.  Lines are keyed
 	by $MAJ:$MIN device numbers and not ordered.  The line for a
 	given device is populated on the first write for the device on
-	"io.cost.qos" or "io.cost.model".  The following nested keys
-	are defined.
+	"io.cost.qos" or "io.cost.model", or when a BPF cost model is
+	attached to it.  The following nested keys are defined.
 
-	  =====		================================
+	  =====		==========================================
 	  ctrl		"auto" or "user"
-	  model		The cost model in use - "linear"
-	  =====		================================
+	  model		The cost model in use - "linear" or "bpf"
+	  name		The name of the attached BPF cost model, shown only while "model" is "bpf"
+	  =====		==========================================
+
+	When BPF cost model support is available, a BPF cost model
+	can be bound to a device by attaching an
+	"iocost_model_ops" struct_ops carrying the whole disk's
+	major:minor as encoded by makedev(3) in its "dev" member (a
+	partition's major:minor is rejected).  The loader supplies
+	"dev" when the map is created and it cannot be changed
+	afterward.  Attaching creates the controller if needed, like an
+	io.cost.model write does, switches the device's pricing to the
+	model and populates the device's line in this file and in
+	"io.cost.qos" if it did not exist yet.  Attaching fails with
+	-EBUSY if the device already has a model attached, with
+	-EINVAL if the model fails its attach-time validation, with
+	-EOPNOTSUPP if dev names a partition or a device without a
+	multiqueue queue, and with -ENODEV if dev does not name an
+	existing device or if the device has gone away.  Updating the
+	link to a different model is not supported and fails with
+	-EINVAL or -EOPNOTSUPP; switching models requires detaching
+	first.  The attached model prices IOs only while the
+	controller is enabled through "io.cost.qos"; attaching does
+	not enable it.  IOs issued directly by the root cgroup bypass
+	the model's per-IO pricing; the completion-time sizing of
+	their requests still uses the attached model's transfer
+	coefficients.
+
+	While a model is attached, "model" selects between it and the
+	builtin model: "model=bpf" switches to the attached model and
+	"model=linear" switches back to the builtin model, and neither
+	detaches the struct_ops.
+
+	Detaching removes the model, after which "model=bpf"
+	fails and the device prices with the builtin model again.
+	Device removal ejects the attached model as well, while the
+	struct_ops link remains until userspace destroys it.  "ctrl"
+	accepts only "auto" and "user" and never selects a model.  The
+	builtin coefficients take effect again when switched back.
 
 	When "ctrl" is "auto", the kernel may change all parameters
 	dynamically.  When "ctrl" is set to "user" or any other
@@ -2125,7 +2163,9 @@ IO Interface Files
 	automatic changes are disabled.
 
 	When "model" is "linear", the following model parameters are
-	defined.
+	defined.  They remain writable while "model" is "bpf"; while
+	"bpf" is selected, the readback shows only "model=bpf" and the
+	attached model's "name".
 
 	  =============	========================================
 	  [r|w]bps	The maximum sequential IO throughput
-- 
2.43.0

