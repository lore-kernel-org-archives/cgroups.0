Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322339;
	b=s+ijLK27q+U//82HsZ+VdQh2+zpoVjsH277DdnDQPdw+2NT12JONk6wVJ5XA1dFEjhRZ
	 VAfAA7xbbUYXDoFz3ESZEqfOdq81qqfTaVpGW9Xxm5gjZvtDVe7FX6Nz9PE7j+BV08ThU
	 TIpogUKHSnfxQN5JYYgseXQYRpof2clEiEL1LNf987P53gpbPjTQdj5EZv7j+REEBLX+G
	 0sG8i1hP7Ytv2eII5qUhM9T/VuiO6aZawVyRnCbJSwFuges54mv4+dmEAc3/fqs/pJ/kg
	 dBYOehhc+Q/qtv85AObNnatQZwVKaEHEZhxoCYHF2APbWOTfmpR4vswKD2JNnYPAQ3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322339;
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
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID;
	bh=5Qxacex3zZHNjpDt7ba8uxmdE4ZXn1rpTgL5RYTnf/c=;
	b=j26o2/wTDPkwZMSz/os+CDvLr8SWptFDO5BhS+Pfl2HxEdr+2T/1CVtEojsPTOOTlqlL
	 ouHNEy+7EK9dxilzhJAF8kGQDCWWyJRRisYv0tv2EOoknCBkCXpTINpJp7GueVecCgpSm
	 gYiUCcWK3A4Ql6rqVK1Z8BfXSeLgwWR0CWO/J8L0DgLKHwHP9t3B13xSB2K/Esf1A6YLV
	 ZJWzG72NUKauWQp7AC3EAbr1SQs1lhY9U+Q59RJSgBZQW3kw27TR5lrdfFblt0g5IehrQ
	 819697zUsQNPKoxs/Z69/29oS8j1cOElcLahdAOqPBQ679C6OiD6QRnACNPSvqNsfVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=dtlwySUC;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=K5FQCEQO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97135606A31D
	for <cgroups@vger.kernel.org>; Tue, 15 Dec 2026 08:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97135606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=dtlwySUC;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=K5FQCEQO
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3tcpX1914600;
	Tue, 15 Dec 2026 08:12:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=5Qxacex3zZHNjpDt7ba8uxmdE4ZXn1rpTgL5RYTnf/c=; b=
	dtlwySUCTb53NU6aVY1mY+d2Rk6NUeYVik+EBLw/a+fm0z798YugVrHqR4Bkn5sQ
	nx6LMa9+vhemk5jc7DrkXyhYzMwsTKeZHrkmrEikNZpAakHP7LL6JPWx3qg++VNc
	GoygEdGb3QVbZ7n3gUScZVdBcC1oMyQMYmFiuHp3ruQ20Ik0XeJxb4mKoP3c3R0s
	CuM6bAMhQt4vqWHo94W4WGQqUEgYiSCZCUEpI/6yjDSn8KwoKgnqArQ0HtVMzM0K
	OikxZBW7tdWtOmGQKwti+IjJxMI6Au6B0Lh3mzl9U5UjfwiUADkIUb+hVPOALvcc
	4smm+qVJrL4S4YLnWj27Cw==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgypu3f1u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 08:12:05 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF78Qk51786927;
	Tue, 15 Dec 2026 08:12:05 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013040.outbound.protection.outlook.com [40.93.201.40])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jk0w71svf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 15 Dec 2026 08:12:05 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IxjKMyuSPDRXduDhBV3MI82kn/nTddC19Psc6fVALnLRwU7eyhgRi3AkZV4fA24npKX/hBqL448WKoUn5ktN1siOW5EWHQqZZr2dFA1rIYcatt4DQ3j9Bh5WvOB/1HazhA9prk2RVhI6rsEHE7lKJSyZkOUsJo5yTV0ZtgYItmsma7lHFIVOVNV3RsVOQ8M8TccSw0k/8Zqkwr53S5YRYPwISGjzID4H74IxFkgIqo8W6okGQZoppB2hlKQE4fiUoU3twaWFyhUNQxZdMjLBtMF6ul34vdd3QTt4wbnsHmp/yJt8W4+1vmNyss+8z6t07ftmr/k+HURlHlwFEk+b8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5Qxacex3zZHNjpDt7ba8uxmdE4ZXn1rpTgL5RYTnf/c=;
 b=SgZ7q/yK+lGA3dcBFrSFQeBV64jbh990Em6HJ/jtNo7YHA91fPG30VWcFIP+yOyWIR/wZHhn6MqrHp10/si0VqHsh89ODgFP9c0/hJkI7imgGLv4AsQ8RHxirDGrsFXU011/RE0i19rL/h3ftgujZ95d3nY0oCbjDM86nMGOd1YzU2ji6SA/Y6PIFxPErmjlglSwIB3P6BZv2xbZve6sMW+3F5Km77mJ5q1PlCP+gMmlJwptDrdiMNi0jH5yJU88RuUXee4tVQfoP+VU8JWDHkUmvk4UCv0mX4k6kU0IJWnegWPMM70i5ZlBDpmoz4tRmH01bjGCuWjRr8sh+z5VNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5Qxacex3zZHNjpDt7ba8uxmdE4ZXn1rpTgL5RYTnf/c=;
 b=K5FQCEQOTcH7cWHsl/5fwVUwAnaGLPBUSG0BVIfAj61eFwf+ORUgR7BQZT0Tahay2F5NloC81Z9vIsNVg77U/2eXB6z4ZvFtUXdgwdqjbNbSI5XNN0OQQ9EkCyMsEd57On9k9P6wksoPRq8G0bmLAG23vwEki244MOlFZSnvuJE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from IA4PR10MB8469.namprd10.prod.outlook.com (2603:10b6:208:561::8)
 by IA3PR10MB441089.namprd10.prod.outlook.com (2603:10b6:208:712::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 08:12:03 +0000
Received: from IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d]) by IA4PR10MB8469.namprd10.prod.outlook.com
 ([fe80::9433:d7f0:6026:ef8d%5]) with mapi id 15.21.0688.011; Tue, 15 Dec 2026
 08:12:03 +0000
From: gregory.herrero@oracle.com
To: cgroups@vger.kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, longman@redhat.com,
        ridong.chen@linux.dev, peterz@infradead.org
Subject: [PATCH v2 1/2] cgroup/cpuset: Avoid allocating masks during partition teardown
Date: Tue, 15 Dec 2026 09:11:45 +0100
Message-ID: <86d0c5bbfd2f8387810dc063d40220e854d1fe0b.1797322208.git.gregory.herrero@oracle.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797322208.git.gregory.herrero@oracle.com>
References: <20261214205302.12083-1-gregory.herrero@oracle.com> <cover.1797322208.git.gregory.herrero@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P265CA0112.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c3::15) To IA4PR10MB8469.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA4PR10MB8469:EE_|IA3PR10MB441089:EE_
X-MS-Office365-Filtering-Correlation-Id: 094f4301-ca3e-4a2e-d747-08df5a8319fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|4143699003|18002099003|22082099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YvvKVYYECwJ229kJFWLiD1W5LFWeg66J1ddCVOHWpLfe17Q6BDRBEQtEo6jt4QWFttFTh3V7NfgyW5hFrTA9GGuIiXEnlqmIpnuigsxwHGVP6J7gVGa8mERIC7SP5ANIuL8WF8O2/gsJZ9kc2ENRYhIOAl/7obYDq2OlyfMJ79s0PaLD4HNcMLMUhSwWA51mobdyQHDUv8Q13/FHlppaNgAssWLhLsDAo0dlAifF8xv24Fms8RewH1Nrx71vEz2vrx4Pm6hA7ucN95dbr+x6VXt6GvvwqAhmSn6YSwBW/J/ojldTC08RjKQFhXZDslNLnofEIsdrj8CAtiyAq4detpk64zOXNIIKZI/LnKgjNEvCix/RtpNgGJL2r9VemKQGE5yg7vCSAxHhjVGJpnE/ccAMsns5uFqrApIJ+SF0H+wDGoFBJvF6cj00FY3dzlVZSz6dgkvwk3qXxezRXi0Hxp2Kiyzg/rgpdmrhjlpFHLgbzOaWWKvyHo2OJa2sdCtYIPcp7j0BjAFh/Dr/BL/QWGkECkbfHa8d3YrSKlZjo9hkqJ5zEY5LjBzJfcVzj+wovqPxpSUyKVeDeN9K9ak9mLPSpMUYAAg3jbByN4eUa3nrmlqfclV82rcGaurABaXwY2Wqut/1j6IRYQ0vNuGaf6bGTIJtEnDB3HX8ed049D8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR10MB8469.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7mMtJTQKAb4OCuteGnxLuGYmmS/g3BAVh8vSi+V6lBYnQcb7KFbgyXefv4Cv?=
 =?us-ascii?Q?z0v3ZRLJ6S3GHydr9azSi4wDHpg18xiCQDzv1uCNx5S0X8JATY6k2IfUHSn7?=
 =?us-ascii?Q?rcKTqSjhyLkmTYPTiCYhBUfwIem/Ev22DpbhrkBRYaY7UybrKjP6SetVptDm?=
 =?us-ascii?Q?rESrrS94LP7mLEcTk+4vrnJjfSfLcOLl2RIzSaIi1wucySMXXD4ygZkUrdXe?=
 =?us-ascii?Q?IaTS9vUnz2zU6Udn2cH96ZVRQv1e3F4JAFYPfZigsufq6oDV3wn46UjNfchQ?=
 =?us-ascii?Q?JM2VGFavij3jHD/nJE16CcfPPVJd5lwELt7B2zN5lmk8qaVo2Xp3NAjNU/C4?=
 =?us-ascii?Q?sH7mLtbBgZue48calT6LGoTbjngtkyIUgTfj2BL9k2yLSJbBUJF27syZ5/7F?=
 =?us-ascii?Q?0rXC1QVgJzTKr1CpjsgSja/o2LSpufbJkFOMWruDksQKfNSRWvbUjmzdjCGD?=
 =?us-ascii?Q?sNUP+i2hZdRBEX2HHvaVbu2oYDCQHIhhHkPve8rOmRy99M9guq8HIqyzK0Ms?=
 =?us-ascii?Q?Ubjvzvh2yLObXLilTkPN6cvvCv9hTSb0DXO1TSpRjvoG+6U7QIbLHsrqYKrd?=
 =?us-ascii?Q?fsxDlgtWANiwk+gKZFDJGoW0rPaFKswT+ngx48Qd/k9qH8yEs9+NqeSyD4dR?=
 =?us-ascii?Q?a3jd59WyJBonOaOl85nvouRmhI8BrJGPK+NhyuAapMjYFsvbjzU4CR929HSy?=
 =?us-ascii?Q?XiLcVAdL7jpRT/GLUUI4HBlwny3NtQQfm2FIYTRuWN875GzXQUoKJYeJpe0J?=
 =?us-ascii?Q?VTGKaos+ErTUmey1ii6XOCdfbNVldbeb8UXD4oCrnu2STRhBOR8odVJaE6Hl?=
 =?us-ascii?Q?C2xpQotcIJxtfG7dzrEr45dKFgIfO0aS16bDqMkEij++G3GuZjMGonuyyX2G?=
 =?us-ascii?Q?c6D0B7G2RZ8JFkBY1vC593keRzacmMibEvWdjZXi01A5q/FtEOQv4lI87StN?=
 =?us-ascii?Q?qJ4E/T5sy+Zhcqc7QMPe4EpnyLscR5NzXrOhdLxqxSHjeLIsABds74c34BBX?=
 =?us-ascii?Q?B9Wna4LKqm0M8+aeOCj+/p1giZXvK4Jqj0egWu5ea94Kv30ZCIXoXFgXbtvd?=
 =?us-ascii?Q?ZGkUgjOn9Sd8LRomeYK5PUCiDZ+7um8PAnA12z7vT/RT8ge5ark/0d48Sw1l?=
 =?us-ascii?Q?4111SNeG1enmDlT6Wk1uWkEj/L66lUpFpD70gXiYOzOqRgua8Sd36LLMgmKO?=
 =?us-ascii?Q?bgmaawSBXyk/Y+LsuNXZXOzhyxExKWnbaqVhWf8eNvn93WxEyEbQvRq3yiWn?=
 =?us-ascii?Q?QsnQd5H+QAqwuhRsNngLBNvbzl83w2FArLxtqgPe9wPhHXyr2t0uGBg8Zy+D?=
 =?us-ascii?Q?5lNEnXq723/mz+KNCYMTaXnXcdqGpAbzgSzx50aQAZKkBxd01nQkXAPtnrKz?=
 =?us-ascii?Q?7yp3/gB3yLkRvOzmrIIKkImfED5cMYyC3RNw5wS2ZO6UwZdUx6e8geXP4P2T?=
 =?us-ascii?Q?Yu0U6J3dkWEd8tRqQfVJdsgQ0P+R8ToIwZgt9slnVqsYV7T+ESuqdY5N9InN?=
 =?us-ascii?Q?69KXciHjRmN0B0IQOr1TXJDWlLhJAftfe+DZMdkCQ4ScXQpvK/yIb7nGmAGV?=
 =?us-ascii?Q?SgR+fFn5393OqUDWVkKTMQ/7pXuzFoKbbB1C4yqGF0gSCMqewoJT0mHVrVF0?=
 =?us-ascii?Q?Yms78gUeEM3AXYbA9dKFkF7uln9sB286UGaKWKX9a8twyc0fwOlPaYbISNBP?=
 =?us-ascii?Q?6EMJxscxEgwOLNNqsb8yFcHnJFJsdfFAa/EwR/nqhEz/PPBKNRCJURGdZZYL?=
 =?us-ascii?Q?SXPuIUdYShl0xhJWfPUhcTyOhmXELck=3D?=
X-Exchange-RoutingPolicyChecked:
	ICC6ZVDWn8halOB3iMqglxJzvhMq0WFtAa0tZV95w0M+zXZblR94vsIeh8TSoEa2JYTYtHd9fQPrHk3ipi73uryXCs8qlNqLiv6g3edNwUXzCsiB37z7QyKiSx0MsQPgRkRQEnLxL+WGP+b2dO+RXrFzDjgEH6Ih8FQcLtlNVB35OK8OeqQ5QU8F4JQy0+4y9K/IxkWxXj3gkjNTWcoXjsgVwNRpe8e7I3K3UYe3ZFk0QFvMZ22Gb/U4+P9Sr413E+nw5iz1Jg9vNXlf6ljANNBP0VJzcukmFSSm2z+mgD9J8NvG2JhJMNjDPW6i7cq5OKQuyQn1mOj1gn5V+YRbOw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	HDaBiViFp7jeFDrQAmpO34p3zkkf4sZj5sN4Z5O5mF02H68sJljyHVEF82K2+pBLwlhtQqaJFk3lY0n/xx8khkvXQB15QquatOBmSZfsYGElXkzPratauczGY7b9392TfoXQfiVzXl0wAHy8GOh2zH3JRWM7d5QJBdfNSFElGN7tOw194GDvX5Lv6/ZByrCRc8058cOb+FgVXm/WZAGM2hpoE5/X4jZK/vY38km+Qjl6MSDh7zyHCs54bhvLxNZz5PIAyd8xCoNYgQ42TqKiggiB1QTgmApp3JCgAOPnobpougkn+8bB+kxVWPCBHFoPcrHmMkd4JOaBN4XETfFDiuKkyFngZms5aUyE8ZnVDE+xjucHVGR9iTBQljeRgL/a2AT4sEYBEMgZKLyO18wO7QJhisXkKMFUFhr9FqAb08t9U2cpjRtjPpzdBn3+glrY0kvTbCytcM1N0e8LGJPRBmXIQ5FvodFQyXGHKa3RDXMK1xTlGdkxr00V18FZBMN0db2Bc6SfzSisNf9Z+SUlBBTb7Al3uRNImaJc4HH2SimeDnT3cu/pxxbU5qqfcC2ye4ni5L4WJEnhrPZZGSjrXb2njG92fQN1+Z5D3bs5WE0=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 094f4301-ca3e-4a2e-d747-08df5a8319fa
X-MS-Exchange-CrossTenant-AuthSource: IA4PR10MB8469.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:12:03.5084
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C9EObdrcnTzIKR6vHapNBWActDacd2V3eXlIEUM6gOZ6bOllMIEV6YFvCmwNg49nt2a1KaljzmP2lZOieJJfvaYZVJ/vbVvY/MR2mG5qCYE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB441089
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 malwarescore=0 mlxscore=0 suspectscore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 spamscore=0 adultscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150032
X-Proofpoint-ORIG-GUID: dbSTAWXmo8IRf8BeNAN-Cn0_tIyai2oG
X-Authority-Analysis: v=2.4 cv=I5fw19gg c=1 sm=1 tr=0 ts=6b20f655 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=yPCof4ZbAAAA:8 a=WnRm-Na99LwZi2WQxt0A:9
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfXxObjPDGMrFQn
 jQArSvoGVHrwSYg8KEZirUZngUeoqErf8nCGyGRHBW8xWiWWq9kvrv7hNpBxw491PtIQviNtYGl
 u+8f6pL+8Z1oFa2XSyNkTlXbw2IsuudovPqHBDk0oZh4SDY7H2wZzQrhUVzCGGtH/Jmq+qlEXry
 lquFfdK7CiXJj9BqyNBYW8mo3jkB9vPr53mB4lXwh0ZPkeEfDrTzz6v4hPvYAsL7NkVcMPXZ1UA
 TcgcnghxsgabkR5C+lGo+S37nm6MDq7EhDATYU8lPLvpWJQf+DOiZSdt2rOB16oWOfcriAQsroX
 d7EeJnUj2zLWwGrk+Pn1xWRG5BztlvDeqGp/+813bx+VHeoSslVMmFdzV7VDbkvUD3Lme9YM2Zg
 zfrIErlGNUZ4BPJdVbkw0Sva+mATubtxAfbPk738sFCE5kDGI6hPpnl+xgczCHQuTSKGj24Urb3
 OHl61UOqkjWDY+xWh8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX6WJo7YSiq5WV
 KkKF91MwKW0rF9OugWDa6dPA50SdvW+7EThA+f2SkQ8ehVRXOHmyrcO0QO5YRTF3mStIfjGpmX/
 0dziA9yOgLiqmZ2V/CuRE0tzdix5GKlHGV/PWVDEmG23Hp+K05Zl
X-Proofpoint-GUID: dbSTAWXmo8IRf8BeNAN-Cn0_tIyai2oG

From: Gregory Herrero <gregory.herrero@oracle.com>

Commit ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
added a partition reset to cpuset_css_offline() through
update_prstate(). If allocating its scratch cpumasks fails, the reset
returns without releasing the partition's exclusive CPUs. The offline
callback ignores the error.

Commit a22b3d54de94 ("cgroup/cpuset: Fix race between newly created
partition and dying one") moved the reset to cpuset_css_killed(),
which also ignores the error. With failslab targeting the first
scratch allocation, rmdir() succeeds but the parent's effective CPU
mask still excludes the removed partition's CPU.

Allocate the scratch masks once in cpuset_init() using alloc_tmpmasks().
Reuse them under cpuset_mutex and clear them before each use. With the
allocation out of the reset path, make update_prstate() return void.
Partition state errors are still reported through prs_err.

OpenAI Codex assisted with the patch, changelog and failslab test.
Sashiko suggested using alloc_tmpmasks() at boot and returning void.

Fixes: ee8dde0cd2ce ("cpuset: Add new v2 cpuset.sched.partition flag")
Signed-off-by: Gregory Herrero <gregory.herrero@oracle.com>
---
 kernel/cgroup/cpuset.c | 43 ++++++++++++++++++++++++------------------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 089f22e4a71a..2ebc1b38cc0c 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -225,6 +225,9 @@ struct tmpmasks {
 	cpumask_var_t new_cpus;		/* For update_cpumasks_hier() */
 };
 
+/* Scratch masks for update_prstate(), protected by cpuset_mutex. */
+static struct tmpmasks partition_tmpmasks;
+
 void inc_dl_tasks_cs(struct task_struct *p)
 {
 	struct cpuset *cs = task_cs(p);
@@ -2936,21 +2939,22 @@ bool current_cpuset_is_being_rebound(void)
  * update_prstate - update partition_root_state
  * @cs: the cpuset to update
  * @new_prs: new partition root state
- * Return: 0 if successful, != 0 if error
  *
  * Call with cpuset_mutex held.
  */
-static int update_prstate(struct cpuset *cs, int new_prs)
+static void update_prstate(struct cpuset *cs, int new_prs)
 {
+	struct tmpmasks *tmp = &partition_tmpmasks;
 	int err = PERR_NONE, old_prs = cs->partition_root_state;
 	struct cpuset *parent = parent_cs(cs);
-	struct tmpmasks tmpmask;
 	int parent_prs = parent->partition_root_state;
 	bool isolcpus_updated = false;
 	bool disable_partition = false;
 
+	lockdep_assert_held(&cpuset_mutex);
+
 	if (old_prs == new_prs)
-		return 0;
+		return;
 
 	/*
 	 * Treat a previously invalid partition root as if it is a "member".
@@ -2958,8 +2962,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	if (new_prs && is_partition_invalid(cs))
 		old_prs = PRS_MEMBER;
 
-	if (alloc_tmpmasks(&tmpmask))
-		return -ENOMEM;
+	cpumask_clear(tmp->new_cpus);
+	cpumask_clear(tmp->addmask);
+	cpumask_clear(tmp->delmask);
 
 	if (!old_prs) {
 		/*
@@ -2999,9 +3004,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 				err = PERR_ISOPARENT;
 				goto out;
 			}
-			err = update_parent_effective_cpumask(cs, cmd, NULL, &tmpmask);
+			err = update_parent_effective_cpumask(cs, cmd, NULL, tmp);
 		} else {
-			err = remote_partition_enable(cs, new_prs, &tmpmask);
+			err = remote_partition_enable(cs, new_prs, tmp);
 		}
 	} else if (old_prs && new_prs) {
 		int parent_prs = is_remote_partition(cs)
@@ -3031,12 +3036,12 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 			 * invalidated in update_cpumasks_hier().
 			 */
 			isolcpus_updated = true;
-			cpumask_copy(tmpmask.new_cpus, cs->effective_xcpus);
+			cpumask_copy(tmp->new_cpus, cs->effective_xcpus);
 			rcu_read_lock();
 			cpuset_for_each_child(child, css, cs) {
 				if (!is_partition_valid(child))
 					continue;
-				cpumask_andnot(tmpmask.new_cpus, tmpmask.new_cpus,
+				cpumask_andnot(tmp->new_cpus, tmp->new_cpus,
 					       child->effective_xcpus);
 			}
 			rcu_read_unlock();
@@ -3051,10 +3056,10 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 
 	if (disable_partition) {
 		if (is_remote_partition(cs))
-			remote_partition_disable(cs, &tmpmask);
+			remote_partition_disable(cs, tmp);
 		else
 			update_parent_effective_cpumask(cs, partcmd_disable,
-							NULL, &tmpmask);
+							NULL, tmp);
 
 		/*
 		 * Invalidation of child partitions will be done in
@@ -3074,11 +3079,11 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	if (!is_partition_valid(cs))
 		reset_partition_data(cs);
 	else if (isolcpus_updated)
-		isolated_cpus_update(new_prs, tmpmask.new_cpus);
+		isolated_cpus_update(new_prs, tmp->new_cpus);
 	spin_unlock_irq(&callback_lock);
 
 	/* Force update if partition is disabled & update effective_xcpus */
-	update_cpumasks_hier(cs, &tmpmask, disable_partition);
+	update_cpumasks_hier(cs, tmp, disable_partition);
 
 	/* A newly created partition must have effective_xcpus set */
 	WARN_ON_ONCE(!old_prs && (new_prs > 0)
@@ -3088,8 +3093,6 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	update_partition_sd_lb(cs, old_prs);
 
 	notify_partition_change(cs, old_prs);
-	free_tmpmasks(&tmpmask);
-	return 0;
 }
 
 /*
@@ -3582,8 +3585,10 @@ static ssize_t cpuset_partition_write(struct kernfs_open_file *of, char *buf,
 	cpus_read_lock();
 	wait_attach_done_lock();
 
-	if (is_cpuset_online(cs))
-		retval = update_prstate(cs, val);
+	if (is_cpuset_online(cs)) {
+		update_prstate(cs, val);
+		retval = 0;
+	}
 	cpuset_update_sd_hk_unlock();
 	return retval ?: nbytes;
 }
@@ -3923,6 +3928,8 @@ int __init cpuset_init(void)
 	BUG_ON(!zalloc_cpumask_var(&subpartitions_cpus, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&isolated_cpus, GFP_KERNEL));
 	BUG_ON(!zalloc_cpumask_var(&isolated_hk_cpus, GFP_KERNEL));
+	if (alloc_tmpmasks(&partition_tmpmasks))
+		panic("cpuset: Failed to allocate partition scratch masks");
 
 	cpumask_setall(top_cpuset.cpus_allowed);
 	nodes_setall(top_cpuset.mems_allowed);
-- 
2.56.1

