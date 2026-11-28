Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B65A606A31F
	for <kexec@archiver.kernel.org>; Sat, 28 Nov 2026 12:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sR7QFqwQ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8K/jHXY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/r1YbJwid4OtGd1HFi3rPzHoIZuUacRf1ddN11+K5UI=; b=sR7QFqwQkH7/1ze8I1TNQjEqz3
	wbiFnUxSaguFKxQSjeMpjNcWzrGnydUdz7h8Jz+9hk1KfuwhZWI8vMHO+QNKlhhtz72itIBVzwgrY
	405DTVZ81RWLAYLa3AzhITQ1xeXrXK+G1rFZO6+7fTLYjOZUWaWTeg3VKNLhnZM5oNX0f2FuoYpCG
	0FpAdjJM2CCJieXBQvFBYkVovBlU85J7LEZ/bz4an7wgCw1SET5foWUg3BpfAjP+s9IusBdVIKRrS
	j0J25leRaXqvqeB9pnQOiO2S1ciOwP7MY8dJRdlViztkKq6DN63uS70e+WXHFoUF0oIwab6twpc3c
	ywjCikSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXHVa-00000000kak-2qaq;
	Sat, 28 Nov 2026 12:26:26 +0000
Received: from mgamail.intel.com ([198.175.65.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXHVW-00000000kXC-2WOI
	for kexec@lists.infradead.org;
	Sat, 28 Nov 2026 12:26:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795868783; x=1827404783;
  h=date:from:to:cc:subject:message-id;
  bh=IqbOoTlGh5E2EqfKStCCBZT3ds6Oi1Sn82Ge6US3qrs=;
  b=c8K/jHXYn6SQIuS/sKXH0ymExxRlbuYbt9z5hmIkAuF1zR4g/sQKJNs0
   d9c+BOoZqfMI+QvtCno4hSygx73pCRmrSVtvszSK+6gZ3Ntmcq76Qb4XD
   TbLE8GDDbyS+HLnluqGKwn4dfsOn4WUfO3ND5jYJLgaK6pC64LguBI8hD
   kKU2KLc9NFG3CcMrNsGwLnzpKtbAEy9EdrK7XCcDdeedT0DlwGFTibifw
   SvmMdKtRushjTAjb5uZqTnOvuWncmrSEo2XaPO+APB+D46839mO6r752a
   Baud6DoFFK1go/k2v5OxFPoSlb7ioT/8BtlQVe7apr95ozsnkhCQKcfkW
   w==;
X-CSE-ConnectionGUID: yoldzEZ/QZyyN68BoiC17g==
X-CSE-MsgGUID: AL/mgAqoQkuorha5vWHNZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4663296"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4663296"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 04:26:19 -0800
X-CSE-ConnectionGUID: gszYRBpLQuWUJmBkvk9jOQ==
X-CSE-MsgGUID: veKWHK9XSM6pSQ8ki8v/LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12915404"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 28 Nov 2026 04:26:17 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXHVP-00000001Wsz-0uaJ;
	Sat, 28 Nov 2026 12:26:15 +0000
Date: Sat, 28 Nov 2026 20:25:35 +0800
From: kernel test robot <lkp@intel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org
Subject: [liveupdate:kexec-kconfig] BUILD SUCCESS
 c929d557c827b46de53be2c7538f8c8734443eab
Message-ID: <20261128202535.3WSk7Fja-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_042622_706407_49B9D6D6 
X-CRM114-Status: UNSURE (   3.74  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git kexec-kconfig
branch HEAD: c929d557c827b46de53be2c7538f8c8734443eab  arch, kexec: declare kexec and crash capabilities in Kconfig.kexec

elapsed time: 2411m

configs tested: 327
configs skipped: 1

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                 randconfig-2000-20261127    gcc-10.5.0
alpha                 randconfig-2000-20261127    gcc-16.2.0
alpha                 randconfig-2001-20261127    gcc-16.2.0
alpha                 randconfig-2200-20261127    gcc-12.5.0 smatch
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                   randconfig-2000-20261127    gcc-14.4.0
arc                   randconfig-2001-20261127    gcc-16.2.0
arc                   randconfig-2002-20261127    gcc-14.4.0
arc                   randconfig-2003-20261127    gcc-12.5.0
arc                   randconfig-2004-20261127    gcc-14.4.0
arc                   randconfig-2005-20261127    gcc-16.2.0
arc                   randconfig-2200-20261127    gcc-16.2.0 smatch
arc                  randconfig-r2301-20261127    gcc-12     sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                   randconfig-2000-20261127    gcc-10.5.0
arm                   randconfig-2000-20261127    gcc-8.5.0
arm                   randconfig-2001-20261127    gcc-10.5.0
arm                   randconfig-2002-20261127    gcc-10.5.0
arm                   randconfig-2002-20261127    gcc-16.2.0
arm                   randconfig-2200-20261127    gcc-10.5.0 smatch
arm                  randconfig-r2305-20261127    gcc-9.5.0  sparse
arm                  randconfig-r2307-20261127    gcc-13.5.0 sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                 randconfig-2000-20261127    clang-24
arm64                 randconfig-2000-20261127    gcc-10.5.0
arm64                 randconfig-2001-20261127    gcc-10.5.0
arm64                 randconfig-2001-20261127    gcc-8.5.0
arm64                 randconfig-2002-20261127    gcc-10.5.0
arm64                 randconfig-2002-20261127    gcc-8.5.0
arm64                 randconfig-2200-20261127    clang-24   smatch
arm64                randconfig-r2102-20261127    gcc-16.2.0 cocci
arm64                randconfig-r2103-20261127    gcc-15.3.0 cocci
arm64                randconfig-r2106-20261127    gcc-11.5.0 cocci
arm64                randconfig-r2303-20261127    gcc-12     sparse
arm64                randconfig-r2311-20261127    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                  randconfig-2000-20261127    gcc-10.5.0
csky                  randconfig-2000-20261127    gcc-12.5.0
csky                  randconfig-2001-20261127    gcc-12.5.0
csky                  randconfig-2200-20261127    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261127    gcc-16.2.0 cocci
csky                 randconfig-r2106-20261127    gcc-10.5.0 cocci
csky                 randconfig-r2108-20261127    gcc-11.5.0 cocci
csky                 randconfig-r2110-20261127    gcc-11.5.0 cocci
csky                 randconfig-r2302-20261127    gcc-12     sparse
csky                 randconfig-r2304-20261127    gcc-9.5.0  sparse
csky                 randconfig-r2306-20261127    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon               randconfig-2000-20261127    clang-24
hexagon               randconfig-2000-20261127    gcc-12.5.0
hexagon               randconfig-2001-20261127    clang-17
hexagon               randconfig-2001-20261127    gcc-12.5.0
hexagon               randconfig-2200-20261127    clang-24   smatch
hexagon              randconfig-r2109-20261127    gcc-10.5.0 cocci
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                  randconfig-2000-20261127    gcc-14
i386                  randconfig-2001-20261127    clang-22
i386                  randconfig-2001-20261127    gcc-14
i386                  randconfig-2002-20261127    gcc-14
i386                  randconfig-2003-20261127    clang-22
i386                  randconfig-2003-20261127    gcc-14
i386                  randconfig-2004-20261127    clang-22
i386                  randconfig-2004-20261127    gcc-14
i386                  randconfig-2005-20261127    gcc-14
i386                  randconfig-2100-20261127    clang-22   cocci
i386                  randconfig-2101-20261127    clang-22   cocci
i386                  randconfig-2102-20261127    clang-22   cocci
i386                  randconfig-2102-20261127    gcc-14     cocci
i386                  randconfig-2103-20261127    clang-22   cocci
i386                  randconfig-2104-20261127    clang-22   cocci
i386                  randconfig-2105-20261127    clang-22   cocci
i386                  randconfig-2200-20261127    gcc-14     smatch
i386                  randconfig-2300-20261127    clang-22   sparse
i386                  randconfig-2300-20261127    gcc-13     sparse
i386                  randconfig-2301-20261127    gcc-13     sparse
i386                  randconfig-2301-20261127    gcc-14     sparse
i386                  randconfig-2302-20261127    clang-22   sparse
i386                  randconfig-2302-20261127    gcc-13     sparse
i386                 randconfig-r2107-20261127    clang-22   cocci
i386                 randconfig-r2111-20261127    clang-22   cocci
i386                 randconfig-r2111-20261127    gcc-11.5.0 cocci
i386                 randconfig-r2302-20261127    gcc-9.5.0  sparse
i386                 randconfig-r2303-20261127    gcc-9.5.0  sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261127    clang-24
loongarch             randconfig-2001-20261127    clang-24
loongarch             randconfig-2001-20261127    gcc-15.3.0
loongarch             randconfig-2200-20261127    clang-18   smatch
loongarch            randconfig-r2110-20261127    gcc-10.5.0 cocci
loongarch            randconfig-r2307-20261127    gcc-16.2.0 sparse
loongarch            randconfig-r2310-20261127    clang-24   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261127    gcc-11.5.0
m68k                  randconfig-2000-20261127    gcc-16.2.0
m68k                  randconfig-2001-20261127    gcc-13.5.0
m68k                  randconfig-2001-20261127    gcc-16.2.0
m68k                  randconfig-2200-20261127    gcc-9.5.0  smatch
m68k                 randconfig-r2104-20261127    gcc-16.2.0 cocci
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261127    gcc-14.4.0
microblaze            randconfig-2000-20261127    gcc-16.2.0
microblaze            randconfig-2001-20261127    gcc-12.5.0
microblaze            randconfig-2001-20261127    gcc-16.2.0
microblaze            randconfig-2200-20261127    gcc-16.2.0 smatch
microblaze           randconfig-r2100-20261127    gcc-16.2.0 cocci
microblaze           randconfig-r2100-20261127    gcc-8.5.0  cocci
microblaze           randconfig-r2108-20261127    gcc-10.5.0 cocci
microblaze           randconfig-r2301-20261127    gcc-9.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261127    gcc-14.4.0
mips                  randconfig-2001-20261127    gcc-14.4.0
mips                  randconfig-2002-20261127    gcc-14.4.0
mips                  randconfig-2200-20261127    clang-24   smatch
mips                 randconfig-r2109-20261127    gcc-11.5.0 cocci
mips                 randconfig-r2304-20261127    gcc-12     sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261127    clang-24
nios2                 randconfig-2000-20261127    gcc-10.5.0
nios2                 randconfig-2001-20261127    clang-24
nios2                 randconfig-2001-20261127    gcc-11.5.0
nios2                 randconfig-2200-20261127    gcc-8.5.0  smatch
nios2                randconfig-r2107-20261127    gcc-11.5.0 cocci
nios2                randconfig-r2110-20261127    gcc-11.5.0 cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc              randconfig-2000-20261127    gcc-14.4.0
openrisc              randconfig-2001-20261127    gcc-14.4.0
openrisc              randconfig-2002-20261127    gcc-14.4.0
openrisc              randconfig-2200-20261127    gcc-12.5.0 smatch
openrisc             randconfig-r2309-20261127    gcc-16.2.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                randconfig-1000-20261127    gcc-12.5.0
parisc                randconfig-1000-20261128    clang-17
parisc                randconfig-1001-20261127    gcc-12.5.0
parisc                randconfig-1001-20261128    clang-17
parisc                randconfig-2000-20261127    clang-24
parisc                randconfig-2000-20261127    gcc-16.2.0
parisc                randconfig-2001-20261127    clang-24
parisc                randconfig-2001-20261127    gcc-8.5.0
parisc                randconfig-2200-20261127    gcc-10.5.0 smatch
parisc               randconfig-r2102-20261127    gcc-8.5.0  cocci
parisc               randconfig-r2300-20261127    gcc-12     sparse
parisc               randconfig-r2306-20261127    gcc-13.5.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-1000-20261127    gcc-12.5.0
powerpc               randconfig-1000-20261128    clang-17
powerpc               randconfig-1001-20261127    gcc-12.5.0
powerpc               randconfig-1001-20261128    clang-17
powerpc               randconfig-2000-20261127    gcc-15.3.0
powerpc               randconfig-2000-20261127    gcc-8.5.0
powerpc               randconfig-2001-20261127    gcc-15.3.0
powerpc               randconfig-2001-20261127    gcc-9.5.0
powerpc               randconfig-2002-20261127    gcc-15.3.0
powerpc               randconfig-2200-20261127    clang-24   smatch
powerpc              randconfig-r2105-20261127    gcc-16.2.0 cocci
powerpc              randconfig-r2107-20261127    gcc-10.5.0 cocci
powerpc64             randconfig-1000-20261127    gcc-12.5.0
powerpc64             randconfig-1000-20261128    clang-17
powerpc64             randconfig-1001-20261127    gcc-12.5.0
powerpc64             randconfig-1001-20261128    clang-17
powerpc64             randconfig-2000-20261127    gcc-15.3.0
powerpc64             randconfig-2000-20261127    gcc-8.5.0
powerpc64             randconfig-2001-20261127    gcc-15.3.0
powerpc64             randconfig-2002-20261127    clang-24
powerpc64             randconfig-2002-20261127    gcc-15.3.0
powerpc64             randconfig-2200-20261127    gcc-15.3.0 smatch
powerpc64            randconfig-r2104-20261127    gcc-15.3.0 cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                 randconfig-2000-20261127    clang-17
riscv                 randconfig-2001-20261127    clang-17
riscv                 randconfig-2002-20261127    clang-17
riscv                 randconfig-2003-20261127    clang-17
riscv                 randconfig-2004-20261127    clang-17
riscv                 randconfig-2005-20261127    clang-17
riscv                 randconfig-2200-20261127    gcc-13.5.0 smatch
riscv                randconfig-r2101-20261127    gcc-8.5.0  cocci
riscv                randconfig-r2308-20261127    gcc-11.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                  randconfig-2000-20261127    clang-24
s390                  randconfig-2001-20261127    clang-24
s390                  randconfig-2002-20261127    clang-24
s390                  randconfig-2003-20261127    clang-24
s390                  randconfig-2004-20261127    clang-24
s390                  randconfig-2005-20261127    clang-24
s390                  randconfig-2200-20261127    clang-18   smatch
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-2000-20261127    gcc-12.5.0
sh                    randconfig-2001-20261127    gcc-12.5.0
sh                    randconfig-2002-20261127    gcc-12.5.0
sh                    randconfig-2003-20261127    gcc-12.5.0
sh                    randconfig-2004-20261127    gcc-12.5.0
sh                    randconfig-2005-20261127    gcc-12.5.0
sh                    randconfig-2200-20261127    gcc-16.2.0 smatch
sh                   randconfig-r2102-20261127    gcc-16.2.0 cocci
sh                   randconfig-r2104-20261127    gcc-8.5.0  cocci
sh                   randconfig-r2108-20261127    gcc-11.5.0 cocci
sh                   randconfig-r2109-20261127    gcc-11.5.0 cocci
sparc                              allnoconfig    clang-24
sparc                 randconfig-1000-20261127    gcc-14
sparc                 randconfig-1001-20261127    gcc-14
sparc                 randconfig-2000-20261127    gcc-13.5.0
sparc                 randconfig-2001-20261127    gcc-13.5.0
sparc                 randconfig-2200-20261127    gcc-12.5.0 smatch
sparc                randconfig-r2103-20261127    gcc-8.5.0  cocci
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261127    gcc-14
sparc64               randconfig-1001-20261127    gcc-14
sparc64               randconfig-2000-20261127    gcc-13.5.0
sparc64               randconfig-2001-20261127    gcc-13.5.0
sparc64               randconfig-2200-20261127    clang-20   smatch
sparc64              randconfig-r2100-20261127    clang-24   cocci
sparc64              randconfig-r2103-20261127    gcc-16.2.0 cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261127    gcc-14
um                    randconfig-1001-20261127    gcc-14
um                    randconfig-2000-20261127    gcc-13.5.0
um                    randconfig-2001-20261127    gcc-13.5.0
um                    randconfig-2200-20261127    clang-24   smatch
um                   randconfig-r2105-20261127    gcc-8.5.0  cocci
um                   randconfig-r2106-20261127    gcc-14     cocci
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261127    gcc-14
x86_64      buildonly-randconfig-1000-20261128    gcc-14
x86_64      buildonly-randconfig-1001-20261127    gcc-14
x86_64      buildonly-randconfig-1001-20261128    gcc-14
x86_64      buildonly-randconfig-1002-20261127    gcc-14
x86_64      buildonly-randconfig-1002-20261128    gcc-14
x86_64      buildonly-randconfig-1003-20261127    gcc-14
x86_64      buildonly-randconfig-1003-20261128    gcc-14
x86_64      buildonly-randconfig-1004-20261127    gcc-14
x86_64      buildonly-randconfig-1004-20261128    gcc-14
x86_64      buildonly-randconfig-1005-20261127    gcc-14
x86_64      buildonly-randconfig-1005-20261128    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261127    gcc-14
x86_64                randconfig-1001-20261127    gcc-14
x86_64                randconfig-1002-20261127    gcc-14
x86_64                randconfig-1003-20261127    gcc-14
x86_64                randconfig-1004-20261127    gcc-14
x86_64                randconfig-1005-20261127    gcc-14
x86_64                randconfig-2000-20261127    gcc-14
x86_64                randconfig-2001-20261127    gcc-14
x86_64                randconfig-2002-20261127    gcc-14
x86_64                randconfig-2003-20261127    gcc-14
x86_64                randconfig-2004-20261127    gcc-14
x86_64                randconfig-2005-20261127    gcc-14
x86_64                randconfig-2100-20261127    clang-22   cocci
x86_64                randconfig-2101-20261127    clang-22   cocci
x86_64                randconfig-2101-20261127    gcc-14     cocci
x86_64                randconfig-2102-20261127    clang-22   cocci
x86_64                randconfig-2103-20261127    clang-22   cocci
x86_64                randconfig-2103-20261127    gcc-14     cocci
x86_64                randconfig-2104-20261127    clang-22   cocci
x86_64                randconfig-2105-20261127    clang-22   cocci
x86_64                randconfig-2200-20261127    gcc-14     smatch
x86_64                randconfig-2300-20261127    clang-22   sparse
x86_64                randconfig-2300-20261127    gcc-13     sparse
x86_64                randconfig-2301-20261127    gcc-13     sparse
x86_64                randconfig-2302-20261127    clang-22   sparse
x86_64                randconfig-2302-20261127    gcc-13     sparse
x86_64               randconfig-r2101-20261127    gcc-12     cocci
x86_64               randconfig-r2105-20261127    gcc-14     cocci
x86_64               randconfig-r2111-20261127    gcc-10.5.0 cocci
x86_64               randconfig-r2305-20261127    gcc-12     sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261127    gcc-14
xtensa                randconfig-1001-20261127    gcc-14
xtensa                randconfig-2000-20261127    gcc-12.5.0
xtensa                randconfig-2000-20261127    gcc-8.5.0
xtensa                randconfig-2001-20261127    gcc-12.5.0
xtensa                randconfig-2001-20261127    gcc-14.4.0
xtensa                randconfig-2200-20261127    gcc-10.5.0 smatch
xtensa               randconfig-r2300-20261127    gcc-9.5.0  sparse
xtensa               randconfig-r2311-20261127    gcc-10.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

