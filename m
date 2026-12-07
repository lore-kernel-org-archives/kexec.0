Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D909860A260C
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 17:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UuaHafgt;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=E9OYilSO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X40y0eyJQY4DcXYAOxeXcnofj9sV2V7nOcXr/2NfD4M=; b=UuaHafgtXkRwCS
	lmgY19C8F/u77jkXDKwk69zghQzUaFRGY7V+LSqGV66r4yv4JUPH9X9ERFAaj+iL2rjgQ8debKIhQ
	jUafFtNdYn8dEO8szr5fSvqguRQkx8bqQlLCWNOjyp3gL8C83fdbTF752//f15uuhab/DxjHBI20b
	Ul2TdJak9phjlcEaoZw+VaL+tJIv0bqUiz23pmsHAIEG9LajJ9Li5w1msUiZy+mHkdbxkIGc10bpo
	2qVojpgTjkCtNeNr1NsXsGpHnNxVOxHrmnv9lSXVZiFxBgx1m4E1ALipFdYjqD8NoGVlLycKrbzFm
	BtptY303WtvlbKLm/gGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacvW-00000006n61-1zuH;
	Mon, 07 Dec 2026 17:55:02 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacvS-00000006n1P-2uV5
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 17:55:01 +0000
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVDht2799665;
	Mon, 7 Dec 2026 17:54:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=X40y0eyJQY4DcXYAO
	xeXcnofj9sV2V7nOcXr/2NfD4M=; b=E9OYilSO2ei9FNTvrzUaXVMPtEnCYMO8X
	RPNbDmkivWEJyyGMt/tVn+tdHrkt6RXkxa6qlK3qKJZtXaE1XMiwhAhhsOUy3p/7
	/guDIc+UUqV81AU2nvOKNdlubzDQpUY/qLn71buSW5clhYgX8gYUlfsR2PTMZbpd
	bRwoivmX06Kci+jbINnCr4qCyBNqnP3THrzZ6XWObdM5VPHCjHPUJn/iIKIHyzwj
	qCR6EzkpeuhciPtr+ADQppjXD12YtHGY4Pd2rALA40HuMEmTj97wQLSIe/js7MDh
	7FkEXy/AQvpdKnPRgrBrn7dKMw6eliBfDGmtBZ0h9gjV/MNUH+2Lw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca432770-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GYI2R1649552;
	Mon, 7 Dec 2026 17:54:53 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gx5u5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:54:53 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7HsqGP32309890
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 17:54:52 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1CAFB5806E;
	Mon,  7 Dec 2026 17:54:52 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1F5C458066;
	Mon,  7 Dec 2026 17:54:49 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 17:54:48 +0000 (GMT)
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
Subject: [PATCH v2 7/8] s390/kdump: Skip the crashkernel CMA DMA wait
Date: Mon,  7 Dec 2026 18:54:23 +0100
Message-ID: <20261207175424.3406224-8-zaslonko@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX1Prt7je9ZxFp
 08hCWVSVDuybjwZ8+fXnv+qAAmwNdy9nPmXuzhsrBv97z9/RXP7gUAq1KO+eAQFRmm/sxhoCPAo
 GPkuvQ+FtNI+co1TXnY1G4N3eb7HOmZFsuZJlELihiOPHvv06mD/CfccjhkfbCFQej70dO9WQG5
 XWUjBsu9GZg3MhvG5j91If3RKJd67DeaEGs7RVhIlqPa7t6OJQWXAMFsQPcBq8JLnt6+4JzBglh
 609CwN3H2Nr1jw+sfzj2vgZXMzI73158c4BHN2OZp9iDZhR6dCcQF+VgEzBgPUVF+jR+grscgyl
 yE/uAlBrz22EcVsYbENkNFOAPCsDm/e+fqtNprr3qZTt2DBtVeV8AEvMtGCy3X2niFXKkQrSJ5s
 r0YYJRcrteYfuZsWjkbZFz5qie8OSpCkWp/6kG+9Mf374TS1fAFfxTeA0/Q9VIVW1HR/N7+u2ZO
 d1x/BmvJ0QYROoKMybA==
X-Proofpoint-GUID: 7O28FCYkxBhAMQL9lJY_rgjTTwG7TZAH
X-Proofpoint-ORIG-GUID: 7O28FCYkxBhAMQL9lJY_rgjTTwG7TZAH
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b16f2ee cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=yY0RN1bv6ftNvu01ybYA:9
 a=O8hF6Hzn-FEA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfXxVjgvMzfMj4X
 blxTykTNvbjjUwErQhcKpwf9EjQGx14Dw1y87p22Ns5G+WhTdTULNP31KeeGYM7RjskW7N5cd0l
 ndU6OvPHsW/3ycWa9GFZ0U6vIGkJGgI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_095459_907385_ACFB053C 
X-CRM114-Status: GOOD (  13.58  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With a crashkernel CMA reservation, __crash_kexec() waits 10 seconds
before starting the kdump kernel, so that pending DMA into the CMA
memory can finish.

s390 does not need this: before it jumps to the kdump kernel,
s390_reset_system() issues diag 308 subcode 1, which terminates all
in-flight I/O.

Let architectures override the timeout and set it to 0 on s390.

Signed-off-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
---
 arch/s390/include/asm/kexec.h | 3 +++
 kernel/crash_core.c           | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/arch/s390/include/asm/kexec.h b/arch/s390/include/asm/kexec.h
index 9084b750350d..2e15c4fa70a0 100644
--- a/arch/s390/include/asm/kexec.h
+++ b/arch/s390/include/asm/kexec.h
@@ -97,6 +97,9 @@ void arch_kexec_unprotect_crashkres(void);
 
 bool is_kdump_kernel(void);
 #define is_kdump_kernel is_kdump_kernel
+
+/* s390_reset_system() stops all I/O before the kdump kernel starts */
+#define CMA_DMA_TIMEOUT_SEC 0
 #endif
 
 #ifdef CONFIG_KEXEC_FILE
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..5f60d252f4f1 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -36,7 +36,9 @@ note_buf_t __percpu *crash_notes;
 /* time to wait for possible DMA to finish before starting the kdump kernel
  * when a CMA reservation is used
  */
+#ifndef CMA_DMA_TIMEOUT_SEC
 #define CMA_DMA_TIMEOUT_SEC 10
+#endif
 
 #ifdef CONFIG_CRASH_DUMP
 
-- 
2.55.0


