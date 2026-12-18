Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623168;
	b=Jlfch+HxqRzUXcI0mEDfeF//WW4McwVjpOkTxgTnq1rwrXhyuUC446B44CSW/20mMMbC
	 7hUUGrLnEK9KfDWfDNzxb24GRX7wX6nzGinPim8MFq7KLY0LAMOh9JUm6vlBKNMOWgrrp
	 ECrvYKgIzDeYb9KM/dXk7cW1CKDJTOPKUK6RUMZFdh8pMfY9jS2JyzVNl0ox6YeyirzbE
	 lVQKSSD2OAMWdYhPB8not/pbWC70ozFopQtHc8snaD+X3SkwLhxnfZFTvat3Q2IXlZMw7
	 NT9hWc1WPgwA8SHoDyUJljJizttL/sr/G1BSaoASMbmJGy0xRWkdGMFSPNRzEPNmp2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID;
	bh=1UzHeUh6o31LvINuR8F2ZqrbUiikr8hXmGfpAaZUphM=;
	b=bsjEFgmFECrkiaTwvIDbR/ipPth7JPJpwPne9nOatoPqi1+m5wZetNjN2FCFcQuEQw1j
	 cpgbwigUxqVeKCjniwYMr15cLGIqhN1rF/UojSt9IbNQmDu/kscLhY1GYf78TNlqWzTBl
	 HCp11oJ5025Y5CfHMkdDAEwdhcY19hkLWz9gmc9C8+0bLvYi10xFPGvYCOJXRvzVKumB+
	 A5JEnNfRQ0zcNgseZ2QPLghT4Scs2d/2VAjPLDUuCUh1iZC1oYhj2VGzk6ju0Wi9b0dye
	 EU7f8xmRGI7S2NB9qnfyH3oUo8zef285oUfwSI3VSwmqwMzkj1pkikEC/SORAaATJ/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=N1I0SHEr;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=omkpY2LK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52FE606A32D
	for <cgroups@vger.kernel.org>; Fri, 18 Dec 2026 19:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D52FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=N1I0SHEr;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=omkpY2LK
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBqWan441346;
	Fri, 18 Dec 2026 19:45:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=1UzHeUh6o31LvINuR8F2ZqrbUiikr8hXmGfpAaZUphM=; b=
	N1I0SHErb8F/1JRZsLs/+qOlpAa7RtruB4/Q/KN3v9N5feim6h80JMOp3BIrVVwL
	FvEu84Z9qEnayV8IQfpi9VFz3wLpIz/V4MfeDCLRpFksan4ztEhO/4VcFAPkBI2a
	8uQXaJ/Ck0kgKJLo0ZLDqaqsRNszZRB1N4KYrvWeaH0d+rxFardUNx785TnVH1Nt
	f/xsBCxrPs/TRG6mQkSBgvF5iCwcucfudSqZpMaA93NKV1DIsdpvZMb/hFydI2Ed
	pnJxRrLJ8z2fY+TRgbQiZxxeYrSkb+ad3gjOWGuyoW+OCk1h09tyPN058GMA1xuQ
	KO0n4UIyp8VOrb0xViUhQw==
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyhathv3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 19:45:53 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJPWiY1290744;
	Fri, 18 Dec 2026 19:45:52 GMT
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012015.outbound.protection.outlook.com [40.93.195.15])
	by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jn9fskn3u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 19:45:52 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IKEcoKQffNE0BDHjq1PKfNXgtnP0PR+HiBQstnj2HdKBz8jStkN5oET/Mz2NghglVOi27bGRc4U7+88uBJHaKT+atjtBSRYpOQbvdVrBXEgZR3OWhQph9X2H7pqVOo62REFTnJKFaT1t30ZuD9iZaGFAMRbPSh13ATjNZ7j+uDK/FMgZGLRkXkoKoYicoeJXLaJlBU0pjLsfDKDghDcA7pjZ1WusQV+OBtoO8Ot+ag1JfHHCY3J29o3Tf8Ph66dIqAJOsfHt56P36KuSu66cikdaWyyNoiBqZ9gusU1hZu2n0EF9MHhDo1Ywq6L56Ts0ioG+z4dS4kLBVd+KXFT4TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1UzHeUh6o31LvINuR8F2ZqrbUiikr8hXmGfpAaZUphM=;
 b=oP5w7MfjNL/GKAp9IHXmV87otQdEK1skhZietjF2kfwizAY8OQj9x9WAi1dXLHBkVZAKIn78Zz5GIBzmsPvhcnF4hnophGnGJVYKcCVptrDtbOB20U3Ncy9+JCDvDPSsM6y4N+q3aSvwSEIZTaF6sljthQuiWB7cpsCKHm4ibhZKu8/wFcbdAVwp4OqN15mY1mbjU4KwFZC77i4CKErbl8zynr7lzlYTQPy5ZUPBVbQQjOxRR3YYyKXK1XLvpAZC6iL8Lo2yvlLIl15tEjNdGJaPgVFbbrSUFdv1mWz1L+tahmOvP0hzByC8Qk5dzHy9JS4lMEmW1+x8G/3PnsyzQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1UzHeUh6o31LvINuR8F2ZqrbUiikr8hXmGfpAaZUphM=;
 b=omkpY2LKvL45xqEKHq6KoCDPgzSl9twxMQjP6P0tSf9G5vfgc2mIjubEO66SLDpE1qpoNW28w2m+BQ0Rb5M7Wd+ULZdanbGHyqC1r8qo8meOHLCY+DaZEBqf+5P5+gzCJ7/EXZigSQsKpXE+Ug8dvdF8nqL+mFCbWxuaL4xMIvY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by PH0PR10MB5871.namprd10.prod.outlook.com (2603:10b6:510:149::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 19:45:44 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 19:45:44 +0000
From: gregory.herrero@oracle.com
To: cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
        ridong.chen@linux.dev, peterz@infradead.org
Subject: [PATCH v4 2/2] cgroup/cpuset: Serialize partition reset against writers
Date: Fri, 18 Dec 2026 20:45:24 +0100
Message-ID: <20261218194531.43814-2-gregory.herrero@oracle.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797622375.git.gregory.herrero@oracle.com>
References: <cover.1797540207.git.gregory.herrero@oracle.com>
 <cover.1797622375.git.gregory.herrero@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR10CA0006.namprd10.prod.outlook.com
 (2603:10b6:a03:255::11) To IA4PR10MB8469.namprd10.prod.outlook.com
 (2603:10b6:208:561::8)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|PH0PR10MB5871:EE_
X-MS-Office365-Filtering-Correlation-Id: 1ce5c664-ce2f-41eb-fd94-08df5d3f80e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|261021123027099003|261028144727099003|261022075727099003|10067099003|261022105027099003|261026140227099003|261102123227099003|261026121527099003|261021121427099003|56012099006|261009223027099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	CW7ZN6X0WUbmJvGGGTBkyMgLmjDZOq8pdv9l6ylQkyXHmnKLtRa0qhD3SZ8rgp3iMwroRLh8iAtI8B/GGtP+yxik3Y99HCrVjQcL7BoE5juB6ETCAOQDgzRd6z8p94kzN7CGSguGtWVd6UxSvlSiSo27fS1bfpXDmIAvRc98h78d6fpn3mcKGa7ogbeCmvawuIIYjDVvDSu1e5H2SBRO3a5i+oSna6ySqE3iHCYkV82NlQzr3tNaLTQkJmcB6Gxw/HlqxCWsTJATpLkZTBiqrAacdww+S0du71SR4zNYIQ0r/pNxZ5rncXGrLVfFq9HxUWrJDyv9AUYTfun9tWIYb3w+7Nh9pH1OrinSL4atXjRYy/UcuS5/lWq3gS5YWNxiiXU/f0lO3k8R2bX+Lb6vXNcNQto4G5cHcYXVwMBoMN4L3dENQC/X+2iTehg3HQP1lHZlWABvGssSV0s7mzztS3igCkNN3C6JoxUXNv5svtEhKmhndUjernKXH6yNgfp+N/6NdxxbP6PfBO6805HM6ZLKdYtHYnYP+zSsfj0N5Yfe8hQfuPs7Q5jPu4lQ5O8S/T7qdjxuZU0GDhOxKvHQjZOwhz4O8NaPgcoszy1hZk/ByMV5t6ToI5Qo0PFuPArSKhTH2qiykgOK+YmP9rmRqSFq7L0WttRVypPIil0/zRI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(261021123027099003)(261028144727099003)(261022075727099003)(10067099003)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021121427099003)(56012099006)(261009223027099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6+U8iwShC7Uwjymyc4gO7m+pRmHDRZvDl1zLswbGxqiqk2WTFavYL5BWLIpb?=
 =?us-ascii?Q?astMIJDEj6ixU7u1fFfXxJZFlQYIIQQXGnXE8gm+almvCAUcq1allpz7nVsb?=
 =?us-ascii?Q?tnHzV16b9prjbdeUGQYnQ6l5/xQl5XSiYDdn8eD5a8aBQN8nfz4N/48TmTqR?=
 =?us-ascii?Q?3VJOMXenwn9fJeCayUBMfX8819ZO9B441COt+fv84rKq2cB+gJtmVWFsPyNc?=
 =?us-ascii?Q?pOIKalXsoIRCFvE/wkAahO1NrQDsv/XS1ns1jxN5WiKZ6gO7vlBv3UT0dl1M?=
 =?us-ascii?Q?uZ6r4AyNQPtdgh+6j52Efnv+EQZyrqK3ISfra6ySv10gID10u7HdHQAijrgw?=
 =?us-ascii?Q?5pV4zMTydHUbBbj7lmGDxBlsDLlBPEKszKYjALzn4TsqiGtnDa3rFW/UTWpK?=
 =?us-ascii?Q?9Q1QRfw+lHFdZFNGnFwa6DyIN4eXZsdvIkrwOAfUjbbhXinHTTb8HSZhp71j?=
 =?us-ascii?Q?bbpOmIpHFW/J8v+sxq5W2tE9KxhQVshTuQZy7JEYqaihQX8Gtn5TjTjs7o2i?=
 =?us-ascii?Q?QBKsMSWA/DFs40r7Ee2XbeNwrIqTXResKrNz9mm0J34UfpZRxi8k4Q7X6B/i?=
 =?us-ascii?Q?ztHlVqDgFNFpFYPJ/pFdLX+5mPIomEvEYIN1rvgw2o36CJSd7LVwynHlmPlj?=
 =?us-ascii?Q?8i/PurfX2CTD3o0AL6OAbFIyrn7G8MgmydWEUs+FLB1cq2buNQwPGjh+c2mp?=
 =?us-ascii?Q?1K9/RkqRTy9wQSFKk8SiDqsdceIoVrRHDK3Aj7vpVV5SPIIooF4+nBSVLiRj?=
 =?us-ascii?Q?GqAqhySGnmDabeFdp/PKcfsOQQ67Ywcdz7PyDt87RzDf1xpNONrE7ZTSoABY?=
 =?us-ascii?Q?2aGWRRFz9Qj4Si7JyOfA3+mE/45iHlaMip4tRKBrjfkNyFBQ4vRd+mPGemPN?=
 =?us-ascii?Q?ws+oHaySCrRqg4Xlxj7nZAtdCR7D9L7Yh9aOQ+fWwHzUNK11D53jX8n6/VQf?=
 =?us-ascii?Q?METoWjOwpDzlsayVDOhaO3iGmyH3DbNnvPnzE5lHzKpys5i0HWyXFHZpoZ4Z?=
 =?us-ascii?Q?LEnux0gmD+a/97Nn6xB02fPzcCfUqOqE9qmWpU2McaVrgL88u3w5FkEVnDoo?=
 =?us-ascii?Q?JgA9ZysWXT8jZKqLbcmgdo4FYNtxFOoUrhJJ8CYBrLSeQWXnXxToj7nr/OBy?=
 =?us-ascii?Q?kbmSXo9EyJbvc7oFunPFcGS89WyHOnlXM38HOj84Bw+koirpnMe6mgV5qCcD?=
 =?us-ascii?Q?ljS3sBzTecigS2ouD0creExMOhpdnKnkovdXLEzsr0gzMHLDSvdTrVUpiaIv?=
 =?us-ascii?Q?XvzmPU+SxCvQq0r0vmkj62fq2G4e43VLb81N5Agn8uuYbbCLhL0rAXmGqbit?=
 =?us-ascii?Q?1qOLrDxQyenVwZ3iuovGwqSNS7rqGCARPK5YIw1xjIu6lX+uv29EgYZQr2EM?=
 =?us-ascii?Q?fVX72tD3jb/PxGGCXaboZ1rmJ0pPNSKuVBsG+4OLNLpNvjhS0GtkEpbBEyPM?=
 =?us-ascii?Q?6QX0A6dQg+c/X+rrSfKPATx8u5I+WLZ//jesJbKjP4ikxEUGkqi6UNcmNZ9Y?=
 =?us-ascii?Q?5WQkzkBFQ7TElCYgpvczkmW6C8QTt16hWIRqDCJ/DHIgQQHASzEAbTBQ36qh?=
 =?us-ascii?Q?Lojqaa2WoDEldDyxiXb3ind1BIzB6tBEouljNoC72D4MkbTGJaHAtQ2UbpSl?=
 =?us-ascii?Q?LW4BFkEkHwTXCwosMjLh3ypvWwtGGsIcVokV2/QRBPik3YBOVRQDFDvaU/lu?=
 =?us-ascii?Q?AYgCWdpnfzwdm+uZxxuGKPo4RVcDGRnua/vK/nfuPJQuDRR2yFGn8Is2b75Z?=
 =?us-ascii?Q?klf9YFie0OlAqU+6i2WGRD/aakx0VOw=3D?=
X-Exchange-RoutingPolicyChecked:
	EH0Z7efnpWD8jqUGBwU6VSV2wBGsD5w4y9oEnTu/dKX1HYNSJkTs2heS27K5Qo4Sr4aM8m3KKw0PywdmEgJqY4LkFgrYp5q39hCbf8/SwmIEwHwnNsxzM5el8kI3V7TkfJAgi3VbAdrSU5mi/CRzZ4LyH6MuD1N0NhTojVstoymGEIzD6ppbtIB2NznzR+gESgr+eOwKEDJ7LIR8ecfaIuup0oHpnFkekM/Scmj1OBDd+3Hq1u4hfHkDSApyTHlKcK2e5dA8T78e9Bi4dx2WJ+GVfxRbCOmZq4vSAtvQCsqRlyPuKOTt+CidRdB6rtE9/EFFkJivm46btntkx40ldQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	0+m8lEC6pDe7O2aAQzNEgmMlkTT4KQelwqT3iTZkJU7k9OAsHWBHeW/LaL1Duw4tXuoC0pcHvOfhKluPmyoLC8XzqyYmLUGdSPG+v1smxzBSdBgGIp+lrO7iK68sTLIpBcn/wA9tp0dLRbrLd4wnXzYhU7UXt/uiKnmGbaE4dsfUnCTquiLHoQA4Ga4yHzbUkWjEhEMOu6udcqFd/QJxKfJ4R0FO64SQsPkOUFUJRT5Oy35XJzpeIPP4cAJ8UtAUdFyIRb/gk2NX5FV0tgiTSix3BnO7SZkYRaTzOsxruD3badK/m8Qusfd1mstlF5eRCY6jXyEJqYbF+ulj6TqRs6sigWZ8X5pIWQIW+NijYw8OZlrQ4q9FH5FyuOn0RtTWmOle9JfC9MiWagdAZQmaz0YlAgeHFTV7uBctXDirzZyBbWcOn1k8AJWmhA/7nqIPOrUpqIcCgsIYK44Dyet/pwGqnrhNGyEeth0qL1yphZkPd3RclPsx2zRKAhpZ+FzmPdKDRKx2uJvLq/oKKW3ZGJ4UrAoWy+07rLgd9jPMOYTScFngz9Ld9IJ0qY9mpCNUKlKqk9ktRR3kMj7y2Q8bubemsfoYr6Q6TSKi5IpWdWg=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ce5c664-ce2f-41eb-fd94-08df5d3f80e9
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:45:44.0164
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZhC0c9E/E2dAZMl9kO3+87gE5xK7m6FuD9XI8MSGcinWVdKlzn5SLLoPnjcyYwvvruBJiNvMaMUO5W4A0TXYee0dF1uqhM6pZ4CZjGzjTCk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5871
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 mlxscore=0 suspectscore=0 phishscore=0
 bulkscore=0 mlxlogscore=999 adultscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612180078
X-Authority-Analysis: v=2.4 cv=cZtHPXDM c=1 sm=1 tr=0 ts=6b258d71 b=1 cx=c_pps
 a=e1sVV491RgrpLwSTMOnk8w==:117 a=e1sVV491RgrpLwSTMOnk8w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=yPCof4ZbAAAA:8 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8
 a=xkN8coCbD8m2QDSCbk8A:9 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:13529
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3OCBTYWx0ZWRfX8Zjnk7e3kKbb
 lbQyU3k1L8aiLb9klJGVCyBTlv49Guf/F88LszXECE8P4NKXVbEINsN+ycqVmNHorxd5RmOaYCf
 qC3wXDJH4LWK63TURioX7VgZV3HhqKwmWqoYw0FkY7xnyndFq4V9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3OCBTYWx0ZWRfX7v5WQPnsEqAw
 FPH1vZAuxudhAA7HtmoS+hxa9xrIBx+XPRFUSVSqqhJGVrdmkm0fI0T5hqHcvib3fNtsvGsF8ge
 cFe2D7oeYdsJHH8gWlLktUz5KHnL0JVdwaMBDUs5LNSqYpiltpP2cR1Vc0mH7EafcGmANdQkcL4
 Pp5e9NhIHs3vmE8JyGGmBBNa0H/rcpHW2k12GAtUrB/ROauKFBfIjtMRw4gAjN4AeXJ+wKmSFpO
 /ZioCjeSCg6e6fBh+h33bC7SoekCMpjWabKJpcHFyDAJlEDnqvnTbbfTqp1L635ik+izhTa6Feu
 HtB9F2qACnaPfpnibtpt8QvGz5O59bieEDQjqs7RQFlYrO7JuofS4bj6wgopuK1uuZdb+NLFvI7
 FCq/mfNLei5YMpKQZfEckctBhSRlBgeY2U/2Q/3mGfKzFzbQ6HCdAxr8APebxQt/ea8EWmKDbXT
 REtjjTdX7wLy0Qhuwoo1mbacuRHoPGWeOdY3+TD8=
X-Proofpoint-GUID: upIjx90zpRGUFt_LB8jW3a1KPGiWaoV4
X-Proofpoint-ORIG-GUID: upIjx90zpRGUFt_LB8jW3a1KPGiWaoV4

From: Gregory Herrero <gregory.herrero@oracle.com>

Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
partition and dying one") moved partition cleanup to css_killed().
cpuset_css_killed() resets the partition and releases cpuset_mutex
before cgroup core sets CSS_DYING.

A write to cpuset.cpus.partition can acquire cpuset_mutex in that
window and promote the dying cpuset back to a partition root. The
offline callback no longer resets the partition, so its CPUs can
remain reserved after rmdir() returns.

Set a cpuset-private CS_DYING bit after the reset and before releasing
cpuset_mutex. Writers check it under the same mutex through
is_cpuset_online(). Recheck it under cpuset_mutex during hotplug, as
the traversal can select a cpuset before teardown and acquire the
mutex afterward.

OpenAI Codex assisted with the patch, changelog and race test.
Sashiko suggested tracking the dying state in cpuset's own flags.

Fixes: a22b3d54de94 ("cgroup/cpuset: Fix race between newly created partition and dying one")
Cc: stable@vger.kernel.org
Reviewed-by: Waiman Long <longman@redhat.com>
Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
---
 kernel/cgroup/cpuset-internal.h | 5 ++++-
 kernel/cgroup/cpuset.c          | 5 +++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
index 1ba94ffaff9d..7038c2d01ef5 100644
--- a/kernel/cgroup/cpuset-internal.h
+++ b/kernel/cgroup/cpuset-internal.h
@@ -47,6 +47,9 @@ typedef enum {
 	CS_SCHED_LOAD_BALANCE,
 	CS_SPREAD_PAGE,
 	CS_SPREAD_SLAB,
+
+	/* Internal state set under cpuset_mutex before CSS_DYING. */
+	CS_DYING,
 } cpuset_flagbits_t;
 
 /* The various types of files and directories in a cpuset file system */
@@ -218,7 +221,7 @@ static inline struct cpuset *parent_cs(struct cpuset *cs)
 /* convenient tests for these bits */
 static inline bool is_cpuset_online(struct cpuset *cs)
 {
-	return css_is_online(&cs->css) && !css_is_dying(&cs->css);
+	return !test_bit(CS_DYING, &cs->flags) && css_is_online(&cs->css);
 }
 
 static inline int is_cpu_exclusive(const struct cpuset *cs)
diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 3fb2f267af00..2fd1a8da63c9 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -3754,6 +3754,8 @@ static void cpuset_css_killed(struct cgroup_subsys_state *css)
 	/* Reset valid partition back to member */
 	if (is_partition_valid(cs))
 		update_prstate(cs, PRS_MEMBER);
+
+	set_bit(CS_DYING, &cs->flags);
 	cpuset_update_sd_hk_unlock();
 }
 
@@ -3995,6 +3997,9 @@ static void cpuset_hotplug_update_tasks(struct cpuset *cs, struct tmpmasks *tmp)
 	struct cpuset *parent;
 
 	wait_attach_done_lock();
+	if (!is_cpuset_online(cs))
+		goto unlock;
+
 	parent = parent_cs(cs);
 	compute_effective_cpumask(&new_cpus, cs, parent);
 	compute_effective_nodemask(&new_mems, cs, parent);
-- 
2.56.1

