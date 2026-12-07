Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B21606A6B9
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 17:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mibp9zbn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=UhElT8a8;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=N7nTF91c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eDiHTr3AKhHaC4vLsT1WihLY+YgznncXO7pkBZafdo8=; b=mibp9zbnwRPaDN
	tqKc3vgtyLPeAVlivwb50GqBsXwHxDfRQ1b2nXiXRcwhd3POsgPxiWYzBTV84f4bn+8TnSOeKVhvb
	3Zvz0lQVcgJLivpAz9phHkFoc9y/O8gUyQmpdqVLApVz9uoAyyQh9JOGNLR4iwSdXdQz79szfqi1l
	imtnEyrSnlwYVHEtKFaJHcxG7vSiOHyPkgKQ7hqtob2/J4UnGjMHyHOJE1+0AlTK0GIlNYMJMbn9U
	/D9XYvjKAOE1eYx7/Bygyuxz8mPSlXMSkz5k8UELz5f/y8j6HK38foSfgS1h0W7BfxybJLSz63CId
	mtOkB7azZFurz4JtyyzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacvg-00000006nF6-2xXy;
	Mon, 07 Dec 2026 17:55:12 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacvf-00000006nCz-0p3B
	for kexec@bombadil.infradead.org;
	Mon, 07 Dec 2026 17:55:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=eDiHTr3AKhHaC4vLsT1WihLY+YgznncXO7pkBZafdo8=; b=UhElT8a8AjErErRWHtoQft+Ms6
	7PL1TG0WLmhquf+/pnJR02H8TBjS7UqUIr7hiFyWBrpKY4LGQb00LZqtdpeykPSUXKuzi8bOm7v3Q
	uUMK0D421K3HsNh4P1FLQTsVEIBPYZiN7LH40LXAFVdP3EAY8vjsWDtxC9Hbour8ctA4v/Ka2ff4U
	+qSMUCThA+me8ciy+wyQT0p4awpuJNfTfPepQx4LD0osREY1QLaI1INEhCTGaOXmFXdKXYk6WPvmR
	ZFWGm1/5cn2I6/DlpNDJhGWvWQCjxGxyMKaDOK0aR6cfOkjBKHYjj5E29sVA/9XgZ6qhiMF7AiN3a
	EFJwIWIQ==;
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacvZ-0000000GgbV-3yWf
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 17:55:09 +0000
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GUoAO2663090;
	Mon, 7 Dec 2026 17:54:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=eDiHTr3AKhHaC4vLs
	T1WihLY+YgznncXO7pkBZafdo8=; b=N7nTF91cYRT8NhaxU5ROYIeiN3+vL+SIq
	fWcfZF5iVBYyfUe4T4aQuV1b7Zzoyw53PTKWnrUKjVlOyO4yRCd+hBBu8D7aeuK0
	TYet9WeeSoan8SAxO1qXmF0f/ATWaZ40PnW7qSmKG++fxdkcW7316+ZMskZnGXXd
	YFmvnvaaJWpaXniLkez6nsQQK89bSInF7JrYQLPCd/09XOFp5voPqzJxPJUKElW8
	v5N6YGdm2w1y7TtIFJJ2nONefXfe7B+lv77ozidN5IebAXB4QLU9l9WZ6nuhT2Yn
	uamxmW/y9jD3NdlM6bdgqr1WU4ATrZsKzJj2rLOFZKtz0B6LPWjcA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s1ywc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:57 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYJuH2805563;
	Mon, 7 Dec 2026 17:54:56 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxp2yc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:56 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7HstP720710066
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:54:55 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6FC565805F;
	Mon,  7 Dec 2026 17:54:55 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 731EA5806D;
	Mon,  7 Dec 2026 17:54:52 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:54:52 +0000 (GMT)
From: Mikhail Zaslonko <zaslonko@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Ilya Leoshkevich <iii@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>, Jiri Bohac <jbohac@suse.cz>,
        Jonathan Corbet <corbet@lwn.net>, Usama Arif <usama.arif@linux.dev>,
        linux-s390@vger.kernel.org, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 8/8] Documentation: kdump: Add s390 to crashkernel CMA
Date: Mon,  7 Dec 2026 18:54:24 +0100
Message-ID: <20261207175424.3406224-9-zaslonko@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16f2f1 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=J1kqa5-BvVu_GhhgGX8A:9
X-Proofpoint-GUID: dbWgbDi6Ee8zrznN_YEPu7iiiX5l46nv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfXxKcS75IrzI6s
 hYEn9ic/MULo+mlqozeLMQGQlXuqR268sc2jDaujSq8iDtKO4BlzCJSZlTUdQq26j7YE+MDYCrc
 Y9FC7EauwcZD72DmhLCAspBLQq3v5GRHAcoTHi9WyKa5kir28MzxyOnspZBbBoWTTZcdo+iMlQP
 GvU01Q0Gk0x3w3YMk9Ak3CldGS2/zrqp+IDBgKzb0LCXdHDV3665M6IYifE+STRuR4HEaqa3ST5
 i8qHRNqLoOOqSp1mMclja2/V8HNEp97IQrU4LV5rCpDD4f4oARxHeUtHjlJNa9sJcO/MzqwCbdM
 d7rbr7FpY3aQ2vtyGkh5nPUKHlcJ64nDPwuEWYff+knOOzb/W4c3pSz1T28GnJAoE6KcXRWW2Kl
 4U1JwQCfP2tvvpQMiE8E4zTfpqca5lJU+mQR4bYun5srIuALXsY7aJSqevmrYcD8GkEtkFobogR
 W+2pBJwn/dMEspGAwcA==
X-Proofpoint-ORIG-GUID: dbWgbDi6Ee8zrznN_YEPu7iiiX5l46nv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfXxOR+N83X3Pes
 O7M5uRGqtRV8FIqBpEnnb7pqjJoEMvmFTBGF+RW+Drb2OSNdvWmAhXhupv0ScE9SF4CQIUUDT3m
 iYcR1DjxUqwwYlhh2Md5M8zL5speS50=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_175506_222365_4192BC37 
X-CRM114-Status: GOOD (  17.59  )
X-Spam-Score: -1.7 (-)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add s390 to the architectures supporting crashkernel=size,cma and
mention that on s390 only kexec_file_load() passes the CMA memory on to
the kdump kernel.

Signed-off-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
---
 Documentation/admin-guide/kdump/kdump.rst       | 3 +++
 Documentation/admin-guide/kernel-parameters.txt | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/kdump/kdump.rst b/Documentation/admin-guide/kdump/kdump.rst
index 91779205d145..8377246696ca 100644
--- a/Documentation/admin-guide/kdump/kdump.rst
+++ b/Documentation/admin-guide/kdump/kdump.rst
@@ -348,6 +348,9 @@ crashkernel syntax
 	less reliable and possibly incomplete kdump is preferable to no kdump at
 	all.
 
+	On s390 the CMA memory is passed on only to a crash kernel loaded with
+	kexec_file_load(), e.g. with "kexec -s -p".
+
 Boot into System Kernel
 -----------------------
 1) Update the boot loader (such as grub, yaboot, or lilo) configuration
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a1fb40e50009..fdff1c330237 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1099,7 +1099,7 @@ Kernel parameters
 			It will be ignored when crashkernel=X,high is not used
 			or memory reserved is below 4G.
 	crashkernel=size[KMG],cma
-			[KNL, X86, ARM64, RISCV, PPC] Reserve additional crash
+			[KNL, X86, ARM64, RISCV, PPC, S390] Reserve additional crash
 			kernel memory from CMA. Existing hugetlb_cma memory is
 			used first, and dedicated CMA areas are reserved for any
 			remaining amount. For example:
-- 
2.55.0


