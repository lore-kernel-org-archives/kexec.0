Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F60606A320
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BSwzxEHE;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=BTGO/CHc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BxHZ8AzyRmRaVPcoVdueIWgMUji1UqZLfFU48SFWYR8=; b=BSwzxEHERtw/P1412XCTiMJe8c
	q7ujSn2Oq0MTHy+b7kt5Dvqsd63rKnmJgenFeUi4xSUrCUv/iFkjffaJFrgmXysLFJrFXOcmyfFRI
	w1qFSd91VStlua7IOwLYYMCrPEXiM5Fl1NbeubnkHZsunLbp6UxkfUlZf+hUL1FYs0TU1CRXQbe98
	oMzxPgJnCncOhfH4pgH2cEA9u4LoKgsmYdaJeHJdyg2YHNgk0YntE4NEStrfzq2orxNCR9F8dMfNJ
	OcPbCQCAvwt36FKip3i63pG/C/d2exdiFjsKLByi7JMJLggdokHvk7D8M8UmJ8KKe1ubJD9XWRRVr
	b9928jPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi93-0000000F5pr-1jKG;
	Thu, 24 Dec 2026 12:42:09 +0000
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.34.181.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi8v-0000000F5ll-0UyH;
	Thu, 24 Dec 2026 12:42:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116121; x=1829652121;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=BxHZ8AzyRmRaVPcoVdueIWgMUji1UqZLfFU48SFWYR8=;
  b=BTGO/CHc73s5Gl8CAErIIKe0+T27WU410yhTv060uMjqcQCQIBhlmzeP
   LajK9mwRcT+9GCwz//268Ps62+0N7MvifXrUVI7alAZ5MAhk5Y8xEKjYf
   3vSMq8VF/lPTQ+hQ5yanvLLzjH0UDClMrx10TCkQOs5rXmVSs8H2f09r/
   K5TfiiUx4mL9jZ5X2RDIEnc/CUl1IdnsEIa0G1Y+Avxf9xm1PcvSZo2fk
   cMJ/lqf4hBhEuhA0KWZxvxHFlRY1GuUbdTpf+KEvXu8watNKF0foxO/rq
   qVYOUxFixiO2atHgS+X8ph3rOzkBKCtF/9GvxUMeKZ2nigYHsgkayOja0
   g==;
X-CSE-ConnectionGUID: a02ZPeTcQp6qr+2R4HK61A==
X-CSE-MsgGUID: LPgb01xbThKkEF+XIkpHSw==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37870365"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:41:57 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:26976]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id a039a380-cebd-4595-a19e-c8416bab36e9; Thu, 24 Dec 2026 12:41:56 +0000 (UTC)
X-Farcaster-Flow-ID: a039a380-cebd-4595-a19e-c8416bab36e9
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:41:56 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:41:54 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 00/13] liveupdate: cpu_preserve: Cooperative kexec for parked CPUs
Date: Thu, 24 Dec 2026 12:41:19 +0000
Message-ID: <20261224124132.27270-1-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044201_236675_9673E24F 
X-CRM114-Status: GOOD (  24.28  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CPU preservation (cpu_preserve) from the Orphaned Virtual Machines RFC
[1] parks CPUs across a live update kexec. Its users so far, the KVM
Caretaker of RFC v1 [1] and the Linux Caretaker of RFC v2 [2], keep
guests running on those CPUs, and need much more than cpu_preserve to do
so. This RFC tries to show a smaller use of cpu_preserve, which runs no
guest and changes no KVM code, so that cpu_preserve can move ahead apart
from the caretaker designs, with a new release mechanism: cooperative
kexec.

After a live update kexec, the next kernel of [1] keeps every parked CPU
hidden until userspace finishes the CPU's file. Only then does the CPU
leave its park loop through PSCI CPU_OFF, and the kernel starts it again
with CPU_ON, a round trip through firmware that costs up to 831 ms of
downtime on the machines below.

Cooperative kexec extends the park loop state machine with a new release
mechanism. At boot, the incoming kernel discovers the CPUs that can be
released cooperatively, and when smp_init() brings one of them up, sends
it the release command alongside the physical address of its secondary
entry point. The CPU leaves its park loop, turns the MMU off in the
cooperative page, and jumps to that address without going through
firmware. It enters in the same state as the CPU that runs a traditional
kexec.

The numbers below are in ms, at EL2 with RCU grace periods expedited
like the hotplug benchmark of [3], on two machines: a 192-CPU Neoverse
V3 machine and a 144-CPU machine with two Neoverse V2 sockets and a
different firmware. They are medians of 10 kexecs. On the Neoverse V3
machine, A and B ran on the base kernel 507b1167dcd8, C and CP in
another run, and each change is against the A shown.

  +-------------------+---------+---------+---------------+---------+
  |                   |    CPUs |    CPUs | first offline |  change |
  |                   | offline |      up | to all online |  from A |
  +-------------------+---------+---------+---------------+---------+
  | Neoverse V3,   A  |   485.5 |    69.7 |        1449.4 |         |
  | 191 CPUs       B  |   327.5 |    69.7 |        1290.6 |  -158.8 |
  |                C  |   333.5 |    36.4 |        1281.2 |  -168.2 |
  |                CP |   335.6 |    31.8 |        1279.5 |  -169.9 |
  +-------------------+---------+---------+---------------+---------+
  | Neoverse V2,   A  |   300.2 |   836.6 |        1205.0 |         |
  | 143 CPUs       C  |   272.6 |    49.3 |         373.9 |  -831.1 |
  +-------------------+---------+---------+---------------+---------+

  A:  traditional kexec: machine_shutdown() takes the CPUs offline
      through CPU_OFF, the next kernel starts them with CPU_ON
  B:  A with a cpu_psci_cpu_kill() that polls AFFINITY_INFO without
      sleeping [8]
  C:  this RFC, all secondary CPUs parked [4]
  CP: cooperative kexec with the parallel CPU bringup [6] of [5]

In a traditional kexec, cpu_psci_cpu_kill() sleeps up to 1 ms per CPU
when its first AFFINITY_INFO call reports the CPU still on. A busy wait
there, as in B, was proposed and dropped in review as tuned to one
firmware [7]. Cooperative kexec does not have that problem, as it does
not use firmware to confirm that a CPU is dead.

From the first CPU going offline to all CPUs online, cooperative kexec
saves 168 ms on the Neoverse V3 machine: 152 ms on offlining, and 33 ms
on onlining. The Neoverse V2 machine shows what a slower firmware costs:
CPU_ON adds 5.5 ms per CPU there, and cooperative kexec saves 831 ms,
787 ms of it on onlining.

This RFC presents cooperative kexec as a release mechanism, but it can
also be packaged as a workload. The incoming kernel would then look for
the CPUs that run the cooperative workload and release only those at
boot. Cooperative kexec can also release the CPUs of other workloads,
but those workloads would need to hand their CPUs over in a compatible
state, which this RFC does not cover. The code in this RFC is not ready
for merging, and would need to mature together with cpu_preserve itself.

The RFC has no x86 part, because cooperative kexec would not show a
benefit there today: a traditional kexec on x86 stops all secondary
CPUs at once with an IPI, while cpu_preserve parks them one by one
through CPU hotplug. That changes with CPU hotplug for a set of CPUs
in parallel, which RFC v2 [2] plans as T3.4. The patches can then be
adapted to x86 on top of the x86 support of [1].

The series applies to the next branch of the liveupdate tree,
507b1167dcd8, with the patches of [1] that it needs: 05, 11, 13-18,
21-23 and 25.

[1] https://lore.kernel.org/all/20260920193650.3373435-1-pasha.tatashin@soleen.com/
[2] https://lore.kernel.org/all/20261207040844.3940737-1-tatashin@kernel.org/
[3] https://lore.kernel.org/all/20261019011446.834487-1-pasha.tatashin@soleen.com/
[4] https://git.infradead.org/users/ddinoiu/linux.git/shortlog/refs/heads/cooperative-kexec
[5] https://lore.kernel.org/all/20261009100738.31288-1-will@kernel.org/
[6] https://git.infradead.org/users/ddinoiu/linux.git/shortlog/refs/heads/parallel-cooperative
[7] https://lore.kernel.org/all/20191016153221.GA8978@bogus/
[8] https://git.infradead.org/users/ddinoiu/linux.git/shortlog/refs/heads/kexec-without-sleep

Damian Dinoiu (13):
  liveupdate: cpu_preserve: Drop an unused include
  liveupdate: cpu_preserve: Drop the On-Core condition on CPU files
  liveupdate: cpu_preserve: Extend the mailbox for cooperative kexec
  liveupdate: cpu_preserve: Let the park loop report PARKED itself
  arm64: liveupdate: Turn off TTBR0 walks on a parked CPU
  arm64: Move turn_off_mmu into assembler.h
  arm64: liveupdate: Add the cooperative page
  liveupdate: cpu_preserve: Let the park loop enter the next kernel
  liveupdate: cpu_preserve: Release parked CPUs from boot_secondary()
  liveupdate: cpu_preserve: Free the previous kernel's CPU memory
  liveupdate: cpu_preserve: Check parked CPUs by hardware id at boot
  liveupdate: cpu_preserve: Take back parked CPUs cooperatively at boot
  selftests/liveupdate: Add a vmtest of cooperative kexec

 Documentation/liveupdate/cpu_preservation.rst |  25 +
 arch/arm64/include/asm/assembler.h            |  12 +
 arch/arm64/include/asm/cpu_preserve.h         |   8 +
 arch/arm64/kernel/cpu-reset.S                 |   5 +-
 arch/arm64/kernel/cpu_preserve.c              |  95 +++-
 arch/arm64/kernel/preserve_cpu.S              | 121 +++++
 arch/arm64/kernel/relocate_kernel.S           |   9 +-
 arch/arm64/kernel/smp.c                       |   9 +
 include/linux/cpu_preserve.h                  |  56 ++-
 include/linux/kho/abi/cpu.h                   | 105 ++--
 kernel/liveupdate/Kconfig                     |   9 +-
 kernel/liveupdate/cpu_preserve.c              | 459 +++++++++++++++---
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 .../selftests/liveupdate/luo_cpu_coop.c       | 301 ++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |  61 ++-
 16 files changed, 1153 insertions(+), 124 deletions(-)
 create mode 100644 tools/testing/selftests/liveupdate/luo_cpu_coop.c


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
prerequisite-patch-id: f0fe25f5761ecfe998d2a6835be824c74301ec25
prerequisite-patch-id: d1cf8d2bf19b1fd83bb4b1d359ba4745ea9bbecd
prerequisite-patch-id: e18bcd1611dc98dca9d3e2506e2a930ea8f2caaa
prerequisite-patch-id: 906872c1e101185ae78754626278caed5e2422cc
prerequisite-patch-id: 4951b6543c35d77d7ac32f7f33c68128ac10b3aa
prerequisite-patch-id: bb21ba6e960321cfd2b6ba791fbeed4a622a9d84
prerequisite-patch-id: 08864d4b1284ebdd6a4bebabe3e320e1ce3bbfb0
prerequisite-patch-id: 7f1cabd8862702ccee9ce5e8bcb91d57fff3b993
prerequisite-patch-id: a80237263953ef025b7bc78845ed120e39dd246e
prerequisite-patch-id: c3842ba1ffdaf8efd18bea4d85d04e82537a352d
prerequisite-patch-id: b5ecec3dd004a2c521e6dda8ca7b9ebe1532d319
prerequisite-patch-id: c273beacd20c00f5c5ba068c93e918fbca4cf1b3
-- 
2.47.3


