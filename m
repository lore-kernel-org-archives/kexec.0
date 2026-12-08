Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB6C606A32F
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 06:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=smzPbqNJ;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YjKU8vTk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EFVcJ7+fICmJ1I0reDPEJIDszoO+NTteuXPnMRB/d3U=; b=smzPbqNJmie6zv
	4u6BHhGMOv+b41mwn6OM+k9E/DVBMf28ctJq3x8OBtGikYQhlag01WlDU/+YcpvGTDri6F/v/8134
	MwXfyIBk0QdmVjSMqi754hZ1V7D9VsyJJmAO3ORSOQjtChdVGBiedHMcd0Puwwnvo4b1Ym2Ta/W0O
	mifys3Pv9mkk+5vT3dBiM68+C8zYR2YRd4JDIcFx4zvMRLCzZYePDTJiljfO35htqq/SHsyT68psL
	GR1CFB2LCE3+lZCTg1OCMlsh+tVl3rm3yur+BBzZDRieYJBykE4LLYFlig6fUiJ92OSmuvSV9/Rd5
	Nh8yqIBKBJzar2M4kQUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaofP-00000008Hcj-3xzc;
	Tue, 08 Dec 2026 06:27:11 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaofN-00000008Hb3-0ZvC
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 06:27:10 +0000
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B805gOs3556360;
	Tue, 8 Dec 2026 06:26:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=EFVcJ7+fICmJ1I0re
	DPEJIDszoO+NTteuXPnMRB/d3U=; b=YjKU8vTkP24W82fYBJDjtclQmYozVxnoN
	acPFWx7ENPSZVekJ54lI+lllKNJ++m60Hr/zdZ9soS3tUoyrKeIQDkuqNP7mi0wu
	XcksXlUdM+8w5DaacgoZKCpiUk0SmAzvM1/SWhMLICHUieEhOJW1BfAporkCmxpX
	HxCZA8q+WqpIS9Fxfpwar1Jp5l0ANsupr9vKnJt7/uXqsJYwaWLgT3FYGBexb0zH
	0arsQB65hz8A7ljACCZpjCSneHBFFEeKWunj2gzGwEiQVH/1icYaw3+5DXGgcFI5
	ePizFl/4RoUTV/Hgb4Knpq09X5i3yrQ8NIr6ZTs9IqIfK6p0V3xoQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71q9gp3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:26:58 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B83Brw5234654;
	Tue, 8 Dec 2026 06:26:58 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk992x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:26:58 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B86QvVm64094682
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 06:26:57 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0AB195805A;
	Tue,  8 Dec 2026 06:26:57 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BF16658051;
	Tue,  8 Dec 2026 06:26:52 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.76.189])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 06:26:52 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>,
        Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH 3/5] powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
Date: Tue,  8 Dec 2026 11:55:25 +0530
Message-ID: <20261208062522.536576-10-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208062522.536576-7-srikar@linux.ibm.com>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 6fRpK_DXTCeUb_rqtIG85EHQZyrmlvJI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfXycJQmzQWe/Pc
 9EEZmvdSF/C3l+EdlJy7QFcDYl/nT0BERIR2MRonO566zejWI/Nyu2vk3ci1ANpb3rGGkq5eg2A
 E7jDtZFZ86Ke3oir1FEqSneABvVAbtIaG4UP+C4vlksLpeDVcG3CpISzxO3zZnS18+1Voe16te9
 773qLtZqoRZmzlbc9f9/nt7rlSk5DUp5pwpPpfKQv+k36POLzrdZx3Ts3xzyasoUUG/zl0T0YEf
 MLAw/ABfXGcPucq7blJzknztrOIWlv/j4GTgCBsqZQK4IGLOWDhx9dwzFDcrD7ZXO7Pe3WFP7F0
 3ttNEkOLwulCxSqoobl1qa7aJX331aWGNjIzwbXdhAWxtCzKO0APOdeuzDOhQ1+TQHDg3YvF1MT
 nIr8KFVJismqfa3i2pZUeXXwYNVAII8Nz1rXoOHhNA8HBWLyT6V9EZniqybpANVlISXHi83H3ln
 M3wIUHs6EAsK/iYQHkg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMiBTYWx0ZWRfX1dlSPYq/WKx0
 ZjnlJA6FXnemWN11jIsPuxOGbU77wSEQM7eSXPWQawHZfHHsrAN7MLls0UiT89cAgeSExXMUMNr
 yBi4YxV3r2oZez2tBAPKK29k6OrVjTc=
X-Proofpoint-GUID: FGU1pW8rc3zTmTuMA5PsmrJzW5asc8Ef
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17a333 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=2n5dDPApPDeGetuoejMA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_222709_298718_4CC78B88 
X-CRM114-Status: GOOD (  13.94  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index bc6926dbf148..c2ea9b221d26 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -24,10 +24,12 @@
 #include <linux/cpu.h>
 #include <linux/of.h>
 #include <linux/slab.h>
+#include <linux/crash_core.h>
 #include <asm/prom.h>
 #include <asm/rtas.h>
 #include <asm/firmware.h>
 #include <asm/machdep.h>
+#include <asm/kexec.h>
 #include <asm/vdso_datapage.h>
 #include <asm/xics.h>
 #include <asm/xive.h>
@@ -217,6 +219,7 @@ static int pseries_add_processor(struct device_node *np)
 	int rc = 0;
 	cpumask_var_t cpu_mask;
 	const __be32 *intserv;
+	struct ppc_crash_fdt_arg arg = { .dn = np, .add = true };
 
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -283,6 +286,9 @@ static int pseries_add_processor(struct device_node *np)
 	}
 
 out:
+	if (!rc)
+		crash_update_fdt(&arg);
+
 	cpu_maps_update_done();
 	free_cpumask_var(cpu_mask);
 	return rc;
@@ -299,6 +305,7 @@ static void pseries_remove_processor(struct device_node *np)
 	int len, nthreads, i;
 	const __be32 *intserv;
 	u32 thread;
+	struct ppc_crash_fdt_arg arg = { .dn = np, .add = false };
 
 	intserv = of_get_property(np, "ibm,ppc-interrupt-server#s", &len);
 	if (!intserv)
@@ -322,7 +329,9 @@ static void pseries_remove_processor(struct device_node *np)
 			printk(KERN_WARNING "Could not find cpu to remove "
 			       "with physical id 0x%x\n", thread);
 	}
+
 	cpu_maps_update_done();
+	crash_update_fdt(&arg);
 }
 
 static int dlpar_offline_cpu(struct device_node *dn)
-- 
2.52.0


