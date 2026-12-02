Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D371606A322
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 21:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HDEq4df2;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OlWt5Wlo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=axOjkgRzbkspBDfKPtLMwV9vNfb509kxwVNLuXPFTfY=; b=HDEq4df2mThAiW/qaHTsDwrspl
	ZmZhpdnPPBXS9fC8rbyXsB9VHxQP0nYqaPuRZRC6qAJkDL4qni/HB+pDJUFaJFehtDJews9LmRq3U
	GI0QK84RsvYAIqJ7uRF6ozo27szU+/BHMf3VaFp3f2FqIMDWjF4yfvuahqzqDejqIDZvNjixOY5Gm
	xsHwLwB6wVQw/saQsvt6H6YB43HtDR4jK9E7eFFaoynVHAK2/WcLlGZE+XFIBpK77q1Mssk3uf9Hf
	89eLjdue0/6IoIX2TZmXlLSlKcO5QYkag5InoPLGztNT58sMjLsXS6zGt6XiuBO9TwYM56VYnOMxb
	M992mgjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYro7-0000000Cozz-2TeN;
	Wed, 02 Dec 2026 21:24:07 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYro3-0000000CozN-2Y0t
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 21:24:04 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2J5Tep1282312
	for <kexec@lists.infradead.org>; Wed, 2 Dec 2026 21:24:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=axOjkgRzbkspBDfKPtLMwV9vNfb509kxwVNLuXPFT
	fY=; b=OlWt5Wlo5fgXRh2KVQ4/2Tr9CXHh4MeEogXr7n0E4AHlXjqr2l/sZDL8o
	sN4jAnYpw7Sho4J0VMJEYa7uaxCIXCYTfwqd2eHJbz083qtdvDjufnSvXlI2YMDx
	DDMe0FhCtG9uOQerj4MhkdDhvTRdnezDJnnhGtG9jGYh/lO2kjtI4nTWkLfr6AxS
	juHcZid9SWjgtH2Z9mN7WVmkArmzdXFJhzvJIKHqkNjUT7snvcbRg7cQPv2yl+QF
	k8JPobH6VuZy51OtGajNbZXDpy5HGDEc2Uy3XNN2emCiZhNMR2IkqL5dq7vnqHHY
	X58sFboDHwjkhCJxv+JljiV8/l6XQ==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jan7usnxg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 21:24:01 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LJJlo3002499
	for <kexec@lists.infradead.org>; Wed, 2 Dec 2026 21:24:01 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsbh3a-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <kexec@lists.infradead.org>; Wed, 02 Dec 2026 21:24:01 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2LO0OB4981614
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 21:24:00 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1508158058;
	Wed,  2 Dec 2026 21:24:00 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 98C7058059;
	Wed,  2 Dec 2026 21:23:57 +0000 (GMT)
Received: from li-3c92a0cc-27cf-11b2-a85c-b804d9ca68fa.ibm.com (unknown [9.124.212.88])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 21:23:57 +0000 (GMT)
From: Aditya Gupta <adityag@linux.ibm.com>
To: <kexec@lists.infradead.org>
Cc: Sourabh Jain <sourabhjain@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>
Subject: [RFC PATCH] ppc64: Mention missing /proc or /sys mount
Date: Thu,  3 Dec 2026 02:53:11 +0530
Message-ID: <20261202212311.2284994-1-adityag@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Vvy2kO2n c=1 sm=1 tr=0 ts=6b108c71 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=k5bv7Ojyim8UM4LlSF4A:9
X-Proofpoint-GUID: -AJRGJEmW_Q2EG75jtkXw1O1FdzQmRce
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfXy/Skbkro8Mp8
 AXKGI9MSjq8/xHNSCIcZP2wr/nO5wQLJSjN7eyWh5EEnyDf2Wkjte9Kw+7eZJqfp9YvgklYb1ai
 cEj7erSJCf+vy0//8bXczeAkfN0v7rQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX1m10dy2YX8dR
 FpMMlvg2D1FXJbGCyjAioOIYWmjva4zUfwq0JtqT3TsWcR9eJQApNnMxKGs3UJg8Qi9dAv4g/g/
 +wvt4ydbDGMhm4Nqx7KZW5r6IpnR8TdlUmpNDTBATo+ZG+TesX6QoL2KNOjZI6KIafBS2KxtnaV
 1ZDNWN6HKPplG927BQnonu860QnNRGE+sKiaSQwyrJp0CUDj1kgFlv1NXI30Tw6vbRSFDpPvnNc
 u6d/4ZdvlB0dcicKZ1xEdEo9vyyNx3JojaQEJlfBrxbztN56XwW5vzx1gOjvBBEugk2wUB3PhhT
 ANwBvmFLrkbDc+MtmubV7b4iC9HNqXhswcWb+/8d86+7TkMAdAz924THihHmBMfSv5zY0qkeiIl
 RLcHBFIQ2SzXTGGNzkfoRDV/oMZeEQ5yvyNfdHpLCvjVJuCeFzZza25HvJmpPe/bhjHwDC/ReGQ
 4B/HWvoEoSr72pW8INg==
X-Proofpoint-ORIG-GUID: -AJRGJEmW_Q2EG75jtkXw1O1FdzQmRce
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 clxscore=1011 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020084
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_132403_762876_B433DE25 
X-CRM114-Status: GOOD (  18.29  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On custom initrds, that don't have mount of /sys by default, kexec -p
fails with below error:

  # cat /proc/cmdline
  crashkernel=256M
  # kexec -p -s /kernel
  Memory for crashkernel is not reserved
  Please reserve memory by passing"crashkernel=Y@X" parameter to kernel
  Then try to loading kdump kernel

The error is misleading since it actually failed due to failing to read
linux,crashkernel-base inside /proc/device-tree, which points into sys/

Add checks for /proc and /sys to ensure they are mounted, as they are
required for kexec -p:

  # kexec -p -s /kernel
  Cannot determine crashkernel reservation: /sys is not mounted.
  Please mount sysfs at /sys (e.g. 'mount -t sysfs sysfs /sys') and retry.

  # kexec -p -s /kernel
  Cannot determine crashkernel reservation: /proc is not mounted.
  Please mount procfs at /proc (e.g. 'mount -t proc proc /proc') and retry.

Signed-off-by: Aditya Gupta <adityag@linux.ibm.com>
---
 kexec/arch/ppc64/crashdump-ppc64.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/kexec/arch/ppc64/crashdump-ppc64.c b/kexec/arch/ppc64/crashdump-ppc64.c
index 2816a1b2df4a..9de707d3e901 100644
--- a/kexec/arch/ppc64/crashdump-ppc64.c
+++ b/kexec/arch/ppc64/crashdump-ppc64.c
@@ -622,10 +622,27 @@ int get_crash_kernel_load_range(uint64_t *start, uint64_t *end)
 int is_crashkernel_mem_reserved(void)
 {
 	int fd;
+	struct stat st;
 
 	fd = open(DEVTREE_CRASHKERNEL_BASE, O_RDONLY);
-	if (fd < 0)
+	if (fd < 0) {
+		/*
+		 * The lookup fails, even if memory is reserved, when /proc is
+		 * not mounted or when /sys is not mounted, since
+		 * /proc/device-tree is a symlink into /sys.
+		 */
+		if (stat("/proc/self", &st) != 0)
+			die("Cannot determine crashkernel reservation: "
+			    "/proc is not mounted.\n"
+			    "Please mount procfs at /proc (e.g. "
+			    "'mount -t proc proc /proc') and retry.\n");
+		if (stat("/sys/kernel", &st) != 0)
+			die("Cannot determine crashkernel reservation: "
+			    "/sys is not mounted.\n"
+			    "Please mount sysfs at /sys (e.g. "
+			    "'mount -t sysfs sysfs /sys') and retry.\n");
 		return 0;
+	}
 	close(fd);
 	return 1;
 }
-- 
2.56.1


