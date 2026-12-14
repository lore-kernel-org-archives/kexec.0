Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E546B606A32E
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 04:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1OHk/HRI;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fdRcBuoK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9ERDiMKWUv1tamB9LHn9Zo7o59q5LvkWuvBcSStzb0k=; b=1OHk/HRI1Wi/8S
	f7ujiyuQGUdQUbb47DCzacsdoLTxW+QE1PWyJgPsJncVM5ojeVUxMjTNx5kjQmiRkEuKluqN/M3SV
	Ydl6qz7IjDvIp/LUUoHbnKYNYuwFqlWsivw1UGys0dqNoxOKFpAT7dTe26ymAUIApckP/kKrhIHSq
	7Ya8bJT3dzJ+yZAUJw/sKBmb7AmRRZgPYGzucVBSv1BZm3yrCh5lcbB9GJpD4Trxd1KvZB+ruIK3r
	Grwteo16MwOTUNjh3Sjymb7Mtn0wluscYicmZaby8TyhFufW37ZnkSukxynuU+iLMj5I1sw9GjhgX
	Kq+kLnU0rF2etoRRkMrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxad-00000006BEo-2NK2;
	Mon, 14 Dec 2026 04:23:07 +0000
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcxab-00000006BDo-25wa
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 04:23:06 +0000
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE40C5Y413580;
	Mon, 14 Dec 2026 04:22:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=9ERDiMKWUv1tamB9L
	Hn9Zo7o59q5LvkWuvBcSStzb0k=; b=fdRcBuoKl0Jc4jbt7gyd2NY3RV+m9iE/X
	FIvsfkA+0T8FkpAKNL43cOR75x0Fc17h2Jic8odYyiWtuSJYg21IZNFoxn8N+u4X
	TEUeeFSmFKzIK9bYQnXeZksEGIqspVoZ3vIx6lki0RlgZzvy84hEh+BzOmAbj/gF
	BadIBXG0rfan3LPT+/U1kn9/JYgTDi+vaQD4ZHUmKRFGWV+qljTbe7SoULEmKylT
	88kBPetAFCkedmpLM2craLU45Hv6kCwwqf7uORhRJiYHN7O0xD0qxjADL+ml9Use
	gfdWfe11DDhOaLEb31RuhfrPhRLQCYSJNvC/a4eouLhoNIV0mFzlg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfvygyx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 04:22:55 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3nQKf3389775;
	Mon, 14 Dec 2026 04:22:54 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgb9v7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 04:22:54 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE4Mr8i30671442
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 04:22:53 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 53E1558055;
	Mon, 14 Dec 2026 04:22:53 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BD2345804B;
	Mon, 14 Dec 2026 04:22:48 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.123.7.94])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 04:22:48 +0000 (GMT)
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
Subject: [PATCH v3 3/5] powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
Date: Mon, 14 Dec 2026 09:51:55 +0530
Message-ID: <20261214042153.1520534-10-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214042153.1520534-7-srikar@linux.ibm.com>
References: <20261214042153.1520534-7-srikar@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b1f6f1f cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8 a=2n5dDPApPDeGetuoejMA:9
X-Proofpoint-ORIG-GUID: -B1TzujLlrKTbD3WQ_NFJbJdCTNXWXj5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfXwTyAJMziAnHz
 vnMSjetkq+EUxsB6tIjcM1gdaZRGLphKFXy7J3ZTtTmZHR6Wn6rzHIpuHLLdECAeNYElOmnD+DZ
 azy1qKE9h0ZsiRkKKaFN7h5siWPF874=
X-Proofpoint-GUID: mFhPNyV1WqOh_aAE76JaSK_2GSv0g-D1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNSBTYWx0ZWRfX0YUlozncxBKY
 KS49DBEiWOpReNwiHTKllMwvf5v0kC0rYpCkuPs/i12ObFhWfXtupcRnIpATNEdFLpmCBgPNvcq
 HJtiAiya7OLc1/OzHyTDXBjBnoFFEx9VyL27vtomfsvlqVWbOvfYAC4vVJGN23VFC95DHEb2OEa
 podT0NbJjvPXfB2ZJWPL3bk1JgRh9BpsDU0sXfaQ9QjR7BtDtyrG0eKmTCOdaqIAc985pDbyR3N
 /ArWp1eAgjc4qc1Ktg28fh3vN1TreFvuMEUQ+Kzlf33PtbpKiSe+zzEEjw89RMvi1gqHGDG78eq
 llXSUQuqPiEiFxeUt4W3fK9353/lhKr645EL7GRL9dFd8t88lu0sXrfsnd55nHuXCEMMBItica+
 4pmZ0XSzpmWcVcYZKbv/PUIpBFnXJZMXv+CSA32UhToI1Rk0d+D3IDFAS2nfBXeh8b3zsG8x5mQ
 6uGmaDgsXV6+RR8/71A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140015
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_202305_538173_F5B742DE 
X-CRM114-Status: GOOD (  14.22  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Logical CPU online/offline events do not alter /cpus entries in the
device tree; FDT /cpus nodes only change when CPU cores are added to or
removed from the partition via DLPAR.

Invoke crash_update_hotplug() from pseries_add_processor() and
pseries_remove_processor() so the crash FDT is updated only when CPU
cores are actually added to or removed from the partition.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
---
 arch/powerpc/platforms/pseries/hotplug-cpu.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/hotplug-cpu.c b/arch/powerpc/platforms/pseries/hotplug-cpu.c
index bc6926dbf148..49c2a64ffcd0 100644
--- a/arch/powerpc/platforms/pseries/hotplug-cpu.c
+++ b/arch/powerpc/platforms/pseries/hotplug-cpu.c
@@ -24,10 +24,12 @@
 #include <linux/cpu.h>
 #include <linux/of.h>
 #include <linux/slab.h>
+#include <linux/kexec.h>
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
+		crash_update_hotplug(ppc_crash_update_fdt, &arg);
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
@@ -322,6 +329,8 @@ static void pseries_remove_processor(struct device_node *np)
 			printk(KERN_WARNING "Could not find cpu to remove "
 			       "with physical id 0x%x\n", thread);
 	}
+	crash_update_hotplug(ppc_crash_update_fdt, &arg);
+
 	cpu_maps_update_done();
 }
 
-- 
2.52.0


