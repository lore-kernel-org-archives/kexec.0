Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB104606A32F
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 09:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nNOKqfqa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=p1GBhEF1;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cLL1ZLaU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4EZiQi87jsuVLCx0xdIxGbVrC1R1Ho3Z43rJCtRNt3w=; b=nNOKqfqal/JLdo
	FpnnBu9rjsZ96O9TyBg/ExmMMzxfhUANCAFfKk2uzR5lCndzHhFaicxUfQirOJueMas6sYXLjbjEJ
	XAqwjf66MmMFXb/V56aw4sCnIVISVP4rWd4G2O9/UdQLbgP4NGnVgWxo6Gf9b0KnDGw8vCzWyc2oj
	TSUqFI5UBk3NmZOkYW4+uoV4bfmBnEGXEh1daHKCP0CYWIRDLpjboCloUss7QXNGc5wz9US4DWS5K
	GImzMTNsfT3xzVJCytN85nu8DsoIOqhWdJxUZG1lTi6/S88ud8+aC9H6jYyWVrpeNwRzrtZClU2nN
	vSi23gewwEJKzumXQPew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE0B-0000000BOMN-0DFC;
	Wed, 09 Dec 2026 09:30:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbE02-0000000BOG5-0deB
	for kexec@bombadil.infradead.org;
	Wed, 09 Dec 2026 09:30:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=4EZiQi87jsuVLCx0xdIxGbVrC1R1Ho3Z43rJCtRNt3w=; b=p1GBhEF1IwTiRb6wHTL/uXsUk0
	W63BeyhhBc/WQ7sQzeywCGppXyq/D22akGQRBF77qN6a4IGC+Yz5mhFV5tVYnN5mDlaXffIuAt7XC
	GkjF3bNSQev1EDe5J+05xz5ib5NnyYKqyQRKM6vLNGcYdRcYTHwgkDTQMeZ6lqsX0IFaTfULHWvJx
	abGoy0SEIZT8Qd4EgofVy2NsoBynR0jfCP8OcM8u/u54AKhLdGC3BTdeiuKHvaRubuf7zQ9yozMhh
	jNMEjV/CYPQhNI406TlnOWnUnQA25gS7Us1oLscrppm1bcUHB29tOcIKT3shkNsTeACjG9BfdqJX/
	BCwJV7Kw==;
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDzz-00000000YUi-1vaG
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 09:30:09 +0000
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B980Kna3181119;
	Wed, 9 Dec 2026 09:29:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=4EZiQi87jsuVLCx0x
	dIxGbVrC1R1Ho3Z43rJCtRNt3w=; b=cLL1ZLaUkcxBuFy9CXCshiQY0B1o7gvlR
	H+SbquNqOdt1loCPsBiQZvaIwNNlCt4LbrbMr2ZcxLH5MuptOIZq4SoWnRogiX/N
	SWl3XKxHVGqEPzgvi9XRMJTELloTdajl4/UDKCgf3mASXz1ME8n93efK1ybXkj7t
	rT5djHGI8btq2wDxPgS18+oXivIgMcNX3ALzxDhHV9aiVSH03jo1gljk2zYJzpYf
	2FuLFGDJummXuh3LFAWK374FjQ3dEtUdmqQzdEUdkH3txhPJ1EC5ywYU19IBF5Al
	ZJDFm5wlQJl0EfKLuR0MNjQUD9o3LQIQT/j8Ixeka8s5LeJzM6iIA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uew46-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:29:55 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97YiC72299896;
	Wed, 9 Dec 2026 09:29:54 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxehe57r-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 09:29:54 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B99TrRE21824154
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 09:29:53 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F0D1158054;
	Wed,  9 Dec 2026 09:29:52 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B52A95805C;
	Wed,  9 Dec 2026 09:29:47 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.34.27])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 09:29:47 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Chris Down <chris@chrisdown.name>, Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v2 3/5] powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
Date: Wed,  9 Dec 2026 14:58:39 +0530
Message-ID: <20261209092837.707973-10-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209092837.707973-7-srikar@linux.ibm.com>
References: <20261209092837.707973-7-srikar@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXxtYTDYClqgOJ
 rU1LJP8Z0hbaD7DNLdYNEqNSeNCff2vnwqtT2tPKu/uxBUsy8iPifY7qzKeCPTtFP3oWSuCZ7t+
 Q4/La1Ju6/HnkdBkrzvDGgN23bTBxLDBy3WNp+oGml+UUFsLichAWcS6BuFm7nc3WDJidttPRNq
 f/lj4hPS2uGMVH8ZuFVdqo34ipxpRBvceq+Fvyaov47G6KBKk1eU/phKYQt/NApyqlirnNTs0pV
 Fr1Rc+s9MsLaCNTMpqOfpnM21F+U+Q3XWi+ldb5XQD5oBstCKDtPzLAyNbjtmB5PRZtwgx7/P9h
 OeT6jh8WF14Px2eZ/ov9qJP+LhS7itYEF/Mz+faEAgmBLolAmB9bdmQl+Ly5eal+C5/y4/rwYo7
 Mup2awTNVT/3j45f/4mCEMBedhULdTNSXsS1qCWoh5c+gGIkW3xLLh4H8N0/1c6+Ci8gOEn8ag0
 76XbK1ghqkP/FKRo4EQ==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b191f93 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=2n5dDPApPDeGetuoejMA:9
X-Proofpoint-GUID: c_qx_UHJ02thjw9lNWeewN1S8K4dHXTr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX3i/6Aw83kkoP
 0SVyAGS1l9JyQtcSGbeDeb0euegOl1GHPdftJrqJwDLW4DzCXZH2x/HIuUo00Wg5SqecBepA/CH
 RxZdBg8m3AU2qxZs0q5ISz2PzGpthso=
X-Proofpoint-ORIG-GUID: BETx7_jEzYEQfa8BqPrGCbXihQUZpIEl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1011
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_093007_662033_72F6D3A3 
X-CRM114-Status: GOOD (  15.36  )
X-Spam-Score: -0.7 (/)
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

Logical CPU online/offline events do not alter /cpus entries in the
device tree; FDT /cpus nodes only change when CPU cores are added to or
removed from the partition via DLPAR.

Invoke crash_update_fdt() from pseries_add_processor() and
pseries_remove_processor() so the crash FDT is updated only when CPU
cores are actually added to or removed from the partition.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index bc6926dbf148..e93fc1763770 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -24,10 +24,13 @@
 #include <linux/cpu.h>
 #include <linux/of.h>
 #include <linux/slab.h>
+#include <linux/kexec.h>
+#include <linux/crash_core.h>
 #include <asm/prom.h>
 #include <asm/rtas.h>
 #include <asm/firmware.h>
 #include <asm/machdep.h>
+#include <asm/kexec.h>
 #include <asm/vdso_datapage.h>
 #include <asm/xics.h>
 #include <asm/xive.h>
@@ -217,6 +220,7 @@ static int pseries_add_processor(struct device_node *np)
 	int rc = 0;
 	cpumask_var_t cpu_mask;
 	const __be32 *intserv;
+	struct ppc_crash_fdt_arg arg = { .dn = np, .add = true };
 
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -283,6 +287,9 @@ static int pseries_add_processor(struct device_node *np)
 	}
 
 out:
+	if (!rc)
+		crash_update_fdt(&arg);
+
 	cpu_maps_update_done();
 	free_cpumask_var(cpu_mask);
 	return rc;
@@ -299,6 +306,7 @@ static void pseries_remove_processor(struct device_node *np)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	struct ppc_crash_fdt_arg arg = { .dn = np, .add = false };
 
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -322,6 +330,8 @@ static void pseries_remove_processor(struct device_node *np)
 			printk(KERN_WARNING "Could not find cpu to remove "
 			       "with physical id 0x%x\n", thread);
 	}
+	crash_update_fdt(&arg);
+
 	cpu_maps_update_done();
 }
 
-- 
2.52.0


