Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F60606A31D
	for <kexec@archiver.kernel.org>; Fri, 18 Dec 2026 04:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PfA/SytZ;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=H2oBjts1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q8rB7UdLtshrDURzoVIiab1hnjAltXQ5W6U3E6a08/s=; b=PfA/SytZ2WJtVMKfdrkHrLcaaA
	NwR2E4cGqzUtuAC3qJf6OlAcVTRglh6I2M2TIXutcQYT/QndTsFSr8kL6Bpi4CUa7H6X7MDkyIqw0
	zd/9dIelaANj0AdfVEIvNNgAFo+KYEPpw6RYqDkwz2GP/UtvtLxVowQRK5Cs2QpF8SrK3FOhVelY3
	O2sf8Issi85k++TT1Gx7T1OSTTWpcyiUyrw8zcL1BvEmY/2Br59DIek7jNGjxn3Jbd/cvE16WL0my
	XzUElWcuBJwh4ETo5ezpMTxUpE2eB8VeQPRYxE8U+ivaSqh0TwwKlWuB+wHbeKAD5G+Viuo9TbH67
	x3e+M9Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePpL-00000001BT2-45O4;
	Fri, 18 Dec 2026 04:44:19 +0000
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePpJ-00000001BSg-35An
	for kexec@lists.infradead.org;
	Fri, 18 Dec 2026 04:44:19 +0000
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI40HMg3178767;
	Fri, 18 Dec 2026 04:43:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=Q8rB7UdLtshrDURzoVIiab1hnjAltXQ5W6U3E6a08
	/s=; b=H2oBjts1Ndo8JG9nNJYSqgNMe79Mx+ZsatvERo1hydLwAB5nCanamS/wV
	pvunitIDycA9ukimdMToDT6PVtJm0NX6RoJy9eVCUPS6wezrxfrmKlJUrc5rLZkZ
	OXyc8decKWnFHrp+4d4oUqu8pImhET+tWy/VM4QWs14g1kkPlgluEL2LGSVwPG7x
	5yr+vZgOEnv8liti3M45tIF6bp2NCm8OdErxHoXPMdhKgzOyj9f/eDHs3DSRmgVp
	ACqBFT9nTFjDhgGWgXotVePvZ72yvBTklmLotxlualZjxJcJ4msXN/yGeaNZqXoo
	NAqxwJZtoAfHyl5HcIkXGCBITr5xQ==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygg5hn0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:43:51 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nfxS1366904;
	Fri, 18 Dec 2026 04:43:51 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jmw5x852m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 04:43:51 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI4hnLC21496480
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 04:43:49 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 134D458059;
	Fri, 18 Dec 2026 04:43:49 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F420E58058;
	Fri, 18 Dec 2026 04:43:35 +0000 (GMT)
Received: from sapthagiri.in.ibm.com (unknown [9.111.0.180])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 18 Dec 2026 04:43:35 +0000 (GMT)
From: Srikar Dronamraju <srikar@linux.ibm.com>
To: linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Dave Young <ruirui.yang@linux.dev>,
        Hari Bathini <hbathini@linux.ibm.com>,
        Sourabh Jain <sourabhjain@linux.ibm.com>
Cc: Anushree Mathur <anushree.mathur@linux.ibm.com>,
        Shivang Upadhyay <shivangu@linux.ibm.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>,
        Srikar Dronamraju <srikar@linux.ibm.com>, linux-kernel@vger.kernel.org,
        kexec@lists.infradead.org
Subject: [PATCH v4 0/5] powerpc/kexec: Preserve /cpus node ordering on kexec and CPU hotplug
Date: Fri, 18 Dec 2026 10:12:02 +0530
Message-ID: <20261218044203.685330-7-srikar@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: _9xK9mCEN4ovypc-vMEcL2toTIpz-ICl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX0FT6tNhy0k91
 ujyWG9abuzPhazbV0b5XfB5+RwsTc881Zhv7GLK77LHN0Obuzt2Q016eVsJ1qPYDzlZNtWY9O7m
 kM7/0vKXAmBIw+hd9PmEOYRaDfZ4OKg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfX9vZ2MbBWFBdq
 iPjJ1ezrXBIZeAm2L/wIMtynspmICFd2G4G3gxzbOSGJJ1ahrzXaURb98EfGjG3BD2wh63kdI5T
 IfqMm8H0cmq7EbaKBSwEG10dEGDyo03ezGz9QBpHpk+Df9176gBa7KuGkmGnq7AAH9QEf3p8UFr
 CbTJaUgUWzNDyLm8EThgWWoshh7p3XL1wVQALgKClWm9h71f6opzxwVGJCvBe7AZwYpVo5NmHrc
 OB3XI5LExF7TAbEAYbc9Vz1bjrLMUGCWJAcptGJfRSe4fnNs34CYcWYFxhvZ6xsd6kW05sczhn4
 8dPX4NpldQLdKeAlLMHSEsnF0nLhmvbbosyVhG08pnMb6O9V9LZDoBFRSZ4fG3pF/VtuGXC0Eeb
 baKoifz/tnrey9fiwr1t4/pGbJVGgP0zv8QbOS9oXJHgc98aAdqNi4RR5xLYYjEuWoU59DXWYsl
 ZmoFM2dmeF/a/hipWJw==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b24ba08 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=WKvwF5RHa5WKWevANA8A:9
X-Proofpoint-GUID: yQkwkWzIPemnvs2HHJIVqT_BqQLbfXnZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180017
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_204417_902100_17B2544E 
X-CRM114-Status: GOOD (  16.33  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 64-bit PowerPC platforms (both pseries and PowerNV), building and
updating the kexec/kdump Flattened Device Tree (FDT) currently ends up
reversing the order of CPU subnodes under /cpus. During kexec_file_load
(kexec -s), update_cpus_node() deletes every CPU subnode under /cpus and
re-adds them sequentially from the live device tree. Because
fdt_add_subnode() inserts each new subnode at the head of the parent's
child list, rebuilding /cpus this way reverses the order of all CPU nodes
in the FDT. Furthermore, DLPAR CPU add/remove operations prepend newly
attached CPU nodes to the head of the live /cpus child list.

On both PowerVM (pseries) and OPAL (PowerNV), firmware populates /cpus
subnodes in ascending hardware CPU ID order at boot, and
smp_setup_cpu_maps() assigns logical CPU numbers by walking /cpus in
device-tree order. When the kexec or kdump kernel subsequently boots from
a reversed or reordered FDT, logical CPU numbering and NUMA node
mappings end up inverted or shifted.

For example, on a 12-core (96-CPU) system across 3 NUMA nodes:

At initial boot (and with this series):
  # lscpu | grep NUMA
  NUMA node(s):                            3
  NUMA node0 CPU(s):                       0-55
  NUMA node2 CPU(s):                       56-63
  NUMA node3 CPU(s):                       64-95

With kexec -s before this series:
  # lscpu | grep NUMA
  NUMA node(s):                            3
  NUMA node0 CPU(s):                       40-95
  NUMA node2 CPU(s):                       32-39
  NUMA node3 CPU(s):                       0-31

Additionally, update_crash_fdt() in crash.c was previously triggered from
arch_crash_handle_hotplug_event() on KEXEC_CRASH_HP_ADD_CPU /
KEXEC_CRASH_HP_REMOVE_CPU notifications. Those generic notifications
fire on logical CPU online/offline transitions, which do not alter the
/cpus entries in the device tree. FDT /cpus nodes only change when CPU
cores are added to or removed from the partition via DLPAR
(pseries_add_processor() and pseries_remove_processor()).

This series fixes both issues by:
1. Adding a generic crash_update_hotplug() helper and ppc_crash_update_fdt()
   hook in crash_core under crash_hotplug_lock() and kexec_trylock().
2. Implementing incremental per-CPU FDT node addition/removal helpers
   (add_cpu_node_fdt() / remove_cpu_node_fdt()) and
   ppc_crash_update_fdt() in arch/powerpc/kexec/core_64.c.
3. Invoking crash_update_hotplug() from pseries_add_processor() and
   pseries_remove_processor() on DLPAR CPU core add/remove events.
4. Removing the obsolete update_crash_fdt() path from crash.c and making
   logical CPU online/offline events a no-op for the crash FDT.
5. Updating update_cpus_node() (used during kexec_file_load FDT setup on
   both pseries and PowerNV) to sort the live /cpus CPU nodes by base
   hardware CPU ID in descending order before inserting them via
   add_cpu_node_fdt(), ensuring fdt_add_subnode() places them in
   ascending order matching initial boot.

Changes since v3:
v3: https://lore.kernel.org/all/20261214042153.1520534-7-srikar@linux.ibm.com
- Documented caller preconditions and locking expectations on
  ppc_crash_update_fdt() in arch/powerpc/kexec/core_64.c.
- Guarded update_cpus_node() with CONFIG_KEXEC_FILE instead of
  CONFIG_KEXEC_FILE || CONFIG_CRASH_DUMP, and placed add_node_props()
  under CONFIG_KEXEC_FILE || CONFIG_CRASH_HOTPLUG.
- Rebased to powerpc/next to handle a recent merge.

Changes since v2:
v2: https://lore.kernel.org/all/20261209092837.707973-7-srikar@linux.ibm.com
- Replaced the FDT-specific crash_update_fdt() / arch_crash_update_fdt()
  hook with a generic callback runner crash_update_hotplug() in
  kernel/crash_core.c and ppc_crash_update_fdt() in arch/powerpc,
  releasing crash_hotplug_lock() between bounded kexec_trylock()
  retries to avoid lock-order inversions with CPU hotplug.
- Dropped the duplicate linux/crash_core.h include in
  arch/powerpc/platforms/pseries/hotplug-cpu.c to fix CONFIG_KEXEC_CORE=n
  builds.

Changes since v1:
v1: https://lore.kernel.org/all/20261208062522.536576-7-srikar@linux.ibm.com
- Retried kexec_trylock() in crash_update_fdt() while !kexec_in_progress
  so concurrent kexec_load, kexec_file_load, or memory size queries do
  not drop FDT updates, simplified the hotplug check to
  !image->hotplug_support, and added kernel-doc comments on
  crash_update_fdt() and arch_crash_update_fdt().
- Added a static inline crash_update_fdt() stub to the !CONFIG_KEXEC_CORE
  section of include/linux/kexec.h and placed the declaration/stub
  outside #ifdef CONFIG_CRASH_DUMP in include/linux/crash_core.h.
- Validated FDT segment bounds (sizeof(struct fdt_header) and
  fdt_totalsize()) in get_fdt_index(), checked specifically for
  -FDT_ERR_NOTFOUND in add_cpu_node_fdt() and remove_cpu_node_fdt(),
  and wrapped the in-place FDT update in arch_crash_update_fdt() with
  xchg(&kexec_crash_image, NULL) / xchg(&kexec_crash_image, image) to
  protect lockless panic-path readers.
- Included <linux/kexec.h> before <linux/crash_core.h> (alongside
  <asm/kexec.h>) in hotplug-cpu.c, and moved crash_update_fdt(&arg)
  before cpu_maps_update_done() in pseries_remove_processor().
- Dropped the unused <linux/libfdt.h> include and added an inline
  comment explaining why CPU hotplug actions are skipped in
  arch_crash_handle_hotplug_event().
- Minimized unrelated line rewraps and declaration diffs in
  update_cpus_node(), and documented reusing add_cpu_node_fdt().

Srikar Dronamraju (5):
  crash: Add crash_update_hotplug() helper for arch specific image
    updates
  powerpc/kexec: Implement ppc_crash_update_fdt() with per-CPU FDT
    helpers
  powerpc/pseries: Update crash FDT on DLPAR CPU add/remove
  powerpc/crash: Remove obsolete update_crash_fdt()
  powerpc/kexec: Avoid reversing /cpus nodes in update_cpus_node()

 arch/powerpc/include/asm/kexec.h             |  15 +-
 arch/powerpc/kexec/core_64.c                 | 252 +++++++++++++++++--
 arch/powerpc/kexec/crash.c                   |  75 +-----
 arch/powerpc/platforms/pseries/hotplug-cpu.c |   9 +
 include/linux/crash_core.h                   |   6 +
 include/linux/kexec.h                        |   1 +
 kernel/crash_core.c                          |  48 ++++
 7 files changed, 315 insertions(+), 91 deletions(-)


base-commit: 315f9a1cfc2b526fd48209ca7d1bea4cdc8e2398
-- 
2.52.0


