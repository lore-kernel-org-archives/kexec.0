Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60319606A326
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 02:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wb9avKic;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kH7U/GcF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RaiXRwflylecXwS0Ex3jG8NyE9tXoChABlFksNxc4Mg=; b=wb9avKicGBqYquORk0S/ud5wKl
	dVTOqIeh0OUrYtvGt1eRhjE1pKHL+zlmz621mgkC+bSGFu3RDyCjq99m6xm/pJ5ga2tZEt6fbHLR3
	edqGNyRDqu1gFNzqkdR+HCVqtFUTRJEa+wNwleKcgIxOn+VXT1hEr2eN//PIjfynpEO6Gbzgw6VKr
	qbJl4/1s/GXv2u/kSs7Ljam2CGvYWVBlof/gwFZsc+60ONNC6oO1HeubODSUKUGTDL+V5+fDlXU6z
	7vsW3zfx8o/9qwnRXUZ/xKYrE9FeP94ilKMlcBVaSi0pY1mgmzaciJUfvjhcASkpT5lm/Ipoz/FwU
	8X3x252g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1UM-0000000FacB-0CdG;
	Thu, 17 Dec 2026 02:45:02 +0000
Received: from mgamail.intel.com ([192.198.163.8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1UH-0000000FaZs-0ZL9
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 02:44:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797475497; x=1829011497;
  h=date:from:to:cc:subject:message-id;
  bh=RaiXRwflylecXwS0Ex3jG8NyE9tXoChABlFksNxc4Mg=;
  b=kH7U/GcFoltFxJqdlrZGLgFidx+NiEiRUDl1TLH2FyiimnWI8UiT0Zou
   LaVXp5nYZFRf0BdUXuPDn/0yDnnTuTLJjqJOMZ3Bjqaw8IPCf6U9Q9bqV
   H11PB4z8yqX95ceCMgLrsMBLFauwx8cjMEXKuK89QT359adKVlxVD/Yzj
   vKksbuIZymvFp9P21KwJanGSZJ6FHeKQZJ2Vh3lb5aqUe9lMjRMJes5/p
   ypBSIY8UMYp5FfnVplYR84yBiG3/HJHkiGhshpkRhCu3zXDmTnSBc+oqz
   fPgPteCgwDQC3m6xdKzIpGxWSol9pizoZmIbcIugMGOdekVkmBPwuSKAO
   g==;
X-CSE-ConnectionGUID: 6nDBm/1CQuCoadwia/hNbg==
X-CSE-MsgGUID: QsuerBeqQJOr2nqETOuyBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6464104"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6464104"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 18:44:15 -0800
X-CSE-ConnectionGUID: w52N8aW3SfOD1uRjatjjAA==
X-CSE-MsgGUID: uvBV0s8eRoaJwgGcaGeUPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19260908"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 18:44:13 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe1TW-00000000ME5-31Jb;
	Thu, 17 Dec 2026 02:44:10 +0000
Date: Thu, 17 Dec 2026 10:43:10 +0800
From: kernel test robot <lkp@intel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org
Subject: [liveupdate:liveupdate-7.5] BUILD SUCCESS
 d9ff51319ccb94098dc7a48ba04c1e4213e3922c
Message-ID: <20261217104310.zISQJYDB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_184457_234199_2AE41DA1 
X-CRM114-Status: UNSURE (   3.56  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git liveupdate-7.5
branch HEAD: d9ff51319ccb94098dc7a48ba04c1e4213e3922c  selftests/liveupdate: return KSFT_SKIP when all VM tests are skipped

elapsed time: 3162m

configs tested: 300
configs skipped: 5

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261214    gcc-13.5.0
alpha        randconfig-2001-20261214    gcc-13.5.0
alpha        randconfig-2200-20261214    gcc-12.5.0 smatch
alpha       randconfig-r2108-20261214    clang-17   cocci
alpha       randconfig-r2110-20261214    gcc-11.5.0 cocci
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261214    gcc-8.5.0
arc          randconfig-2001-20261214    gcc-8.5.0
arc          randconfig-2002-20261214    gcc-8.5.0
arc          randconfig-2003-20261214    gcc-8.5.0
arc          randconfig-2004-20261214    gcc-8.5.0
arc          randconfig-2005-20261214    gcc-8.5.0
arc          randconfig-2006-20261214    gcc-8.5.0
arc          randconfig-2007-20261214    gcc-8.5.0
arc          randconfig-2200-20261214    gcc-16.2.0 smatch
arc          randconfig-2200-20261215    gcc-9.5.0  smatch
arc         randconfig-r2109-20261214    clang-17   cocci
arm                 assabet_defconfig    gcc-16.2.0
arm                         defconfig    gcc-16.2.0
arm               omap2plus_defconfig    gcc-16.2.0
arm          randconfig-2000-20261214    gcc-11.5.0
arm          randconfig-2001-20261214    gcc-11.5.0
arm          randconfig-2002-20261214    gcc-11.5.0
arm          randconfig-2003-20261214    gcc-8.5.0
arm          randconfig-2004-20261214    gcc-8.5.0
arm          randconfig-2005-20261214    gcc-8.5.0
arm          randconfig-2006-20261214    gcc-8.5.0
arm          randconfig-2200-20261214    gcc-8.5.0  smatch
arm          randconfig-2200-20261215    clang-17   smatch
arm         randconfig-r2109-20261214    gcc-11.5.0 cocci
arm         randconfig-r2301-20261214    clang-20   sparse
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261214    gcc-11.5.0
arm64        randconfig-2001-20261214    gcc-11.5.0
arm64        randconfig-2002-20261214    gcc-11.5.0
arm64        randconfig-2003-20261214    gcc-16.2.0
arm64        randconfig-2004-20261214    gcc-16.2.0
arm64        randconfig-2005-20261214    gcc-16.2.0
arm64        randconfig-2006-20261214    gcc-16.2.0
arm64        randconfig-2200-20261214    gcc-8.5.0  smatch
arm64        randconfig-2200-20261215    clang-21   smatch
arm64       randconfig-r2302-20261214    gcc-14     sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261214    gcc-14.4.0
csky         randconfig-2000-20261215    gcc-15.3.0
csky         randconfig-2001-20261214    gcc-14.4.0
csky         randconfig-2001-20261215    gcc-15.3.0
csky         randconfig-2002-20261214    gcc-16.2.0
csky         randconfig-2003-20261214    gcc-16.2.0
csky         randconfig-2200-20261214    gcc-12.5.0 smatch
csky        randconfig-r2104-20261214    gcc-16.2.0 cocci
csky        randconfig-r2107-20261214    gcc-11.5.0 cocci
hexagon                  alldefconfig    gcc-16.2.0
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261214    gcc-14.4.0
hexagon      randconfig-2000-20261215    gcc-15.3.0
hexagon      randconfig-2001-20261214    gcc-14.4.0
hexagon      randconfig-2001-20261215    gcc-15.3.0
hexagon      randconfig-2002-20261214    clang-18
hexagon      randconfig-2003-20261214    clang-18
hexagon      randconfig-2200-20261214    clang-24   smatch
hexagon     randconfig-r2106-20261214    gcc-11.5.0 cocci
hexagon     randconfig-r2108-20261214    gcc-11.5.0 cocci
hexagon     randconfig-r2308-20261214    gcc-14     sparse
hexagon     randconfig-r2309-20261214    gcc-8.5.0  sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261214    gcc-14
i386         randconfig-2001-20261214    gcc-14
i386         randconfig-2002-20261214    gcc-14
i386         randconfig-2003-20261214    gcc-14
i386         randconfig-2004-20261214    gcc-14
i386         randconfig-2005-20261214    gcc-14
i386         randconfig-2006-20261214    gcc-14
i386         randconfig-2007-20261214    gcc-14
i386         randconfig-2008-20261214    gcc-14
i386         randconfig-2009-20261214    gcc-14
i386         randconfig-2010-20261214    gcc-14
i386         randconfig-2011-20261214    gcc-14
i386         randconfig-2012-20261214    gcc-14
i386         randconfig-2100-20261214    clang-23   cocci
i386         randconfig-2101-20261214    clang-23   cocci
i386         randconfig-2102-20261214    clang-23   cocci
i386         randconfig-2103-20261214    clang-23   cocci
i386         randconfig-2104-20261214    clang-23   cocci
i386         randconfig-2105-20261214    clang-23   cocci
i386         randconfig-2200-20261214    clang-23   smatch
i386         randconfig-2300-20261214    clang-23   sparse
i386         randconfig-2301-20261214    clang-23   sparse
i386         randconfig-2302-20261214    clang-23   sparse
i386        randconfig-r2105-20261214    gcc-12.5.0 cocci
i386        randconfig-r2106-20261214    clang-17   cocci
i386        randconfig-r2301-20261214    gcc-14     sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261214    gcc-8.5.0
loongarch    randconfig-2000-20261215    gcc-9.5.0
loongarch    randconfig-2001-20261214    gcc-8.5.0
loongarch    randconfig-2001-20261215    gcc-9.5.0
loongarch    randconfig-2002-20261214    clang-18
loongarch    randconfig-2003-20261214    clang-18
loongarch   randconfig-r2107-20261214    gcc-14.4.0 cocci
m68k                  amiga_defconfig    gcc-16.2.0
m68k                        defconfig    clang-22
m68k         randconfig-2000-20261214    gcc-13.5.0
m68k         randconfig-2001-20261214    gcc-13.5.0
m68k         randconfig-2200-20261214    gcc-13.5.0 smatch
m68k        randconfig-r2100-20261214    gcc-12.5.0 cocci
m68k        randconfig-r2300-20261214    gcc-14     sparse
m68k                   virt_defconfig    gcc-16.2.0
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261214    gcc-13.5.0
microblaze   randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze  randconfig-r2104-20261214    gcc-14.4.0 cocci
microblaze  randconfig-r2306-20261214    gcc-14     sparse
mips                 db1xxx_defconfig    gcc-16.2.0
mips         randconfig-2000-20261214    clang-17
mips         randconfig-2000-20261215    gcc-8.5.0
mips         randconfig-2001-20261214    clang-17
mips         randconfig-2001-20261215    gcc-8.5.0
mips         randconfig-2002-20261214    clang-17
mips         randconfig-2002-20261215    gcc-8.5.0
mips         randconfig-2200-20261214    clang-24   smatch
mips         randconfig-2200-20261215    clang-17   smatch
mips        randconfig-r2106-20261214    gcc-14.4.0 cocci
mips        randconfig-r2107-20261214    clang-17   cocci
mips        randconfig-r2308-20261214    gcc-8.5.0  sparse
mips        randconfig-r2311-20261214    gcc-8.5.0  sparse
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261214    gcc-8.5.0
nios2        randconfig-2000-20261215    gcc-9.5.0
nios2        randconfig-2001-20261214    gcc-8.5.0
nios2        randconfig-2001-20261215    gcc-9.5.0
nios2        randconfig-2002-20261214    clang-18
nios2        randconfig-2003-20261214    clang-18
nios2        randconfig-2200-20261214    gcc-8.5.0  smatch
nios2       randconfig-r2104-20261214    gcc-12.5.0 cocci
nios2       randconfig-r2105-20261214    gcc-16.2.0 cocci
nios2       randconfig-r2111-20261214    gcc-14.4.0 cocci
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261214    clang-17
openrisc     randconfig-2000-20261215    gcc-8.5.0
openrisc     randconfig-2001-20261214    clang-17
openrisc     randconfig-2001-20261215    gcc-8.5.0
openrisc     randconfig-2002-20261214    clang-17
openrisc     randconfig-2002-20261215    gcc-8.5.0
openrisc     randconfig-2200-20261214    gcc-16.2.0 smatch
openrisc    randconfig-r2102-20261214    gcc-16.2.0 cocci
openrisc    randconfig-r2303-20261214    gcc-14     sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261214    gcc-8.5.0
parisc       randconfig-2000-20261215    gcc-9.5.0
parisc       randconfig-2001-20261214    gcc-8.5.0
parisc       randconfig-2001-20261215    gcc-9.5.0
parisc       randconfig-2002-20261214    gcc-8.5.0
parisc       randconfig-2003-20261214    gcc-8.5.0
parisc       randconfig-2200-20261214    gcc-10.5.0 smatch
parisc64                    defconfig    clang-22
powerpc      randconfig-2000-20261214    gcc-8.5.0
powerpc      randconfig-2001-20261214    gcc-8.5.0
powerpc      randconfig-2002-20261214    gcc-8.5.0
powerpc      randconfig-2003-20261214    gcc-8.5.0
powerpc      randconfig-2004-20261214    gcc-8.5.0
powerpc      randconfig-2200-20261214    gcc-9.5.0  smatch
powerpc     randconfig-r2101-20261214    gcc-16.2.0 cocci
powerpc64    randconfig-2000-20261214    gcc-8.5.0
powerpc64    randconfig-2001-20261214    gcc-8.5.0
powerpc64    randconfig-2002-20261214    gcc-8.5.0
powerpc64    randconfig-2003-20261214    gcc-8.5.0
powerpc64    randconfig-2004-20261214    gcc-8.5.0
powerpc64    randconfig-2200-20261215    clang-17   smatch
powerpc64   randconfig-r2305-20261214    gcc-14     sparse
powerpc64   randconfig-r2311-20261214    gcc-14     sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261214    clang-20
riscv        randconfig-2001-20261214    clang-20
riscv        randconfig-2002-20261214    clang-20
riscv        randconfig-2003-20261214    clang-20
riscv        randconfig-2004-20261214    clang-20
riscv        randconfig-2005-20261214    clang-20
riscv        randconfig-2006-20261214    gcc-13.5.0
riscv        randconfig-2006-20261215    gcc-8.5.0
riscv        randconfig-2007-20261214    gcc-13.5.0
riscv        randconfig-2007-20261215    gcc-8.5.0
riscv        randconfig-2200-20261214    gcc-8.5.0  smatch
riscv       randconfig-r2103-20261214    gcc-14.4.0 cocci
riscv       randconfig-r2103-20261214    gcc-16.2.0 cocci
riscv       randconfig-r2109-20261214    gcc-14.4.0 cocci
riscv       randconfig-r2307-20261214    gcc-8.5.0  sparse
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261214    clang-24
s390         randconfig-2001-20261214    clang-24
s390         randconfig-2002-20261214    clang-24
s390         randconfig-2003-20261214    clang-24
s390         randconfig-2004-20261214    clang-24
s390         randconfig-2005-20261214    clang-24
s390         randconfig-2006-20261214    gcc-13.5.0
s390         randconfig-2006-20261215    gcc-8.5.0
s390         randconfig-2007-20261214    gcc-13.5.0
s390         randconfig-2007-20261215    gcc-8.5.0
s390         randconfig-2200-20261214    gcc-13.5.0 smatch
s390        randconfig-r2110-20261214    clang-17   cocci
s390        randconfig-r2111-20261214    clang-17   cocci
s390        randconfig-r2300-20261214    clang-20   sparse
sh                          defconfig    gcc-14
sh                  polaris_defconfig    gcc-16.2.0
sh           randconfig-2000-20261214    gcc-10.5.0
sh           randconfig-2001-20261214    gcc-10.5.0
sh           randconfig-2002-20261214    gcc-10.5.0
sh           randconfig-2003-20261214    gcc-10.5.0
sh           randconfig-2004-20261214    gcc-10.5.0
sh           randconfig-2005-20261214    gcc-10.5.0
sh           randconfig-2006-20261214    gcc-13.5.0
sh           randconfig-2006-20261215    gcc-8.5.0
sh           randconfig-2007-20261214    gcc-13.5.0
sh           randconfig-2007-20261215    gcc-8.5.0
sh          randconfig-r2101-20261214    gcc-12.5.0 cocci
sh          randconfig-r2102-20261214    gcc-12.5.0 cocci
sh          randconfig-r2305-20261214    clang-20   sparse
sh                     shx3_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261214    clang-20
sparc        randconfig-2000-20261215    clang-21
sparc        randconfig-2001-20261214    clang-20
sparc        randconfig-2001-20261215    clang-21
sparc        randconfig-2002-20261214    gcc-14
sparc        randconfig-2003-20261214    gcc-14
sparc        randconfig-2200-20261214    gcc-12.5.0 smatch
sparc       randconfig-r2100-20261214    gcc-16.2.0 cocci
sparc       randconfig-r2103-20261214    gcc-12.5.0 cocci
sparc       randconfig-r2108-20261214    gcc-14.4.0 cocci
sparc       randconfig-r2310-20261214    gcc-14     sparse
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261214    clang-20
sparc64      randconfig-2000-20261215    clang-21
sparc64      randconfig-2001-20261214    clang-20
sparc64      randconfig-2001-20261215    clang-21
sparc64      randconfig-2002-20261214    gcc-14
sparc64      randconfig-2003-20261214    gcc-14
sparc64      randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64     randconfig-r2111-20261214    gcc-11.5.0 cocci
sparc64     randconfig-r2310-20261214    gcc-8.5.0  sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261214    clang-20
um           randconfig-2000-20261215    clang-21
um           randconfig-2001-20261214    clang-20
um           randconfig-2001-20261215    clang-21
um           randconfig-2002-20261214    gcc-14
um           randconfig-2003-20261214    gcc-14
um          randconfig-r2102-20261214    gcc-14.4.0 cocci
um          randconfig-r2304-20261214    clang-20   sparse
um          randconfig-r2307-20261214    gcc-14     sparse
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261214    gcc-14
x86_64       randconfig-2001-20261214    gcc-14
x86_64       randconfig-2002-20261214    gcc-14
x86_64       randconfig-2003-20261214    gcc-14
x86_64       randconfig-2004-20261214    gcc-14
x86_64       randconfig-2005-20261214    gcc-14
x86_64       randconfig-2006-20261214    gcc-14
x86_64       randconfig-2007-20261214    gcc-14
x86_64       randconfig-2008-20261214    gcc-14
x86_64       randconfig-2009-20261214    gcc-14
x86_64       randconfig-2010-20261214    gcc-14
x86_64       randconfig-2011-20261214    gcc-14
x86_64       randconfig-2100-20261214    clang-23   cocci
x86_64       randconfig-2101-20261214    clang-23   cocci
x86_64       randconfig-2102-20261214    clang-23   cocci
x86_64       randconfig-2103-20261214    clang-23   cocci
x86_64       randconfig-2104-20261214    clang-23   cocci
x86_64       randconfig-2105-20261214    clang-23   cocci
x86_64       randconfig-2200-20261214    gcc-14     smatch
x86_64       randconfig-2300-20261214    clang-23   sparse
x86_64       randconfig-2301-20261214    clang-23   sparse
x86_64       randconfig-2302-20261214    clang-23   sparse
x86_64      randconfig-r2101-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2105-20261214    gcc-14.4.0 cocci
x86_64      randconfig-r2303-20261214    clang-20   sparse
x86_64      randconfig-r2304-20261214    gcc-14     sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa       randconfig-2000-20261214    gcc-14.4.0
xtensa       randconfig-2000-20261215    gcc-15.3.0
xtensa       randconfig-2001-20261214    gcc-14.4.0
xtensa       randconfig-2001-20261215    gcc-15.3.0
xtensa       randconfig-2002-20261214    gcc-14
xtensa       randconfig-2003-20261214    gcc-14
xtensa       randconfig-2200-20261214    gcc-10.5.0 smatch
xtensa      randconfig-r2100-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2110-20261214    gcc-14.4.0 cocci
xtensa      randconfig-r2302-20261214    clang-20   sparse
xtensa      randconfig-r2306-20261214    gcc-8.5.0  sparse
xtensa      randconfig-r2309-20261214    gcc-14     sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

