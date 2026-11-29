Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF025606A32A
	for <kexec@archiver.kernel.org>; Sun, 29 Nov 2026 21:27:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FWUwaFAa;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YtxeM+40
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fkIPvj1eZQF7oJd/hfR4GZYjKyWYDboIrOfBTzCGwfE=; b=FWUwaFAatL62IyRGNJf2smSBwK
	K3Fon1E/4f/VHdkvCz139Ev8KkEC/fd3bIqNBHUTlBMnYyap/fkIiWHuqQ8IgfTzlnuU1tzL3PHew
	pR1sGVKFhTMKZSFi9GHI9xbCFAuBCFc4JOBWlj112kb8jSQT3pqATEy54TMAHzBBbMvY71oSnuRN9
	E1iquH9zUliO88viY+gMr0OlmIuPOq9yuYQZSQz6mO6o/TmE1bddyDljX0JHpmLIiDOCw8VLLu+eW
	hW6EORnYBrkPw0C934j5TW757Y0kSlzn0uw/f6wtmEuPQ9JN7QYmGImuVEISRK7WjMuN+LDorC/Kq
	RBqd9mOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmQu-00000002VNQ-1R22;
	Sun, 29 Nov 2026 21:27:40 +0000
Received: from mgamail.intel.com ([192.198.163.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXmQr-00000002VMg-2pRL
	for kexec@lists.infradead.org;
	Sun, 29 Nov 2026 21:27:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795987658; x=1827523658;
  h=date:from:to:cc:subject:message-id;
  bh=o31JHTXaVd5xWwC6XtPY5fP6ra9S3gysLzLx+itlcg0=;
  b=YtxeM+406keTbBh2yTZMtf8wCyAUuje8hGBcHZC6iDDzIIYUKQUw1R6R
   EdSfRdvXGG+dDE5t6DC3rNkJwtE3jwRKy8J24VPum9ZuI93SGFHSESKMW
   w4nC0UVcF+a4MG424yLN5PK3Qfw20pYxL9RlVr3C+dz6bdt/3PV8WaTdr
   OjRlHlQkfychwVjMLSvV8PWsRC1hzI8DLg3FhjPymgl26466K8ryGH5xH
   s260/2QehHXsW1NeO+O2q1CWPJwaer8wPD+b1il6NhSVWb6NtNFUKQBX/
   UmhgU51pgjhYC4kXeTWRrEuzvGQUpAwqytf6b8BetQ4KWxiBT6tzLvLH/
   A==;
X-CSE-ConnectionGUID: EeXC2jjRSGCi//2CQpWpwg==
X-CSE-MsgGUID: Zl2AbvDbSF6P7AfUJgb6WA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4812653"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4812653"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 13:27:37 -0800
X-CSE-ConnectionGUID: i+idezorSY6RSJJ2rs98QQ==
X-CSE-MsgGUID: 3AXG2IipQ8SywJqdPSl2/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12651521"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 29 Nov 2026 13:27:35 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXmQm-00000001ZYT-3XpO;
	Sun, 29 Nov 2026 21:27:32 +0000
Date: Mon, 30 Nov 2026 05:27:19 +0800
From: kernel test robot <lkp@intel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org
Subject: [liveupdate:next] BUILD SUCCESS
 a8d435799f3c87231bca0c245fd9e60f31e45135
Message-ID: <20261130052719.5E3y0ibe-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_132737_736649_FDF3605B 
X-CRM114-Status: UNSURE (   4.41  )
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git next
branch HEAD: a8d435799f3c87231bca0c245fd9e60f31e45135  Merge branch 'lu-pci-preservation' into next

elapsed time: 914m

configs tested: 361
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261127    gcc-16.2.0
alpha                 randconfig-2001-20261127    gcc-16.2.0
alpha                 randconfig-2200-20261127    gcc-12.5.0 smatch
alpha                randconfig-r2108-20261127    gcc-14.4.0 cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs103_defconfig    clang-17
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261129    gcc-11.5.0
arc                   randconfig-1001-20261129    gcc-11.5.0
arc                   randconfig-2000-20261127    gcc-16.2.0
arc                   randconfig-2001-20261127    gcc-16.2.0
arc                   randconfig-2002-20261127    gcc-16.2.0
arc                   randconfig-2003-20261127    gcc-16.2.0
arc                   randconfig-2004-20261127    gcc-16.2.0
arc                   randconfig-2005-20261127    gcc-16.2.0
arc                   randconfig-2200-20261127    gcc-16.2.0 smatch
arc                  randconfig-r2110-20261127    gcc-14.4.0 cocci
arc                  randconfig-r2303-20261127    clang-17   sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261129    gcc-11.5.0
arm                   randconfig-1001-20261129    gcc-11.5.0
arm                   randconfig-1002-20261129    gcc-11.5.0
arm                   randconfig-1003-20261129    gcc-11.5.0
arm                   randconfig-2000-20261127    gcc-10.5.0
arm                   randconfig-2001-20261127    gcc-10.5.0
arm                   randconfig-2002-20261127    gcc-10.5.0
arm                   randconfig-2200-20261127    gcc-10.5.0 smatch
arm                  randconfig-r2305-20261127    gcc-9.5.0  sparse
arm                          socfpga_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261129    clang-20
arm64                 randconfig-1001-20261129    clang-20
arm64                 randconfig-1002-20261129    clang-20
arm64                 randconfig-1003-20261129    clang-20
arm64                 randconfig-2000-20261127    gcc-10.5.0
arm64                 randconfig-2001-20261127    gcc-10.5.0
arm64                 randconfig-2002-20261127    gcc-10.5.0
arm64                 randconfig-2200-20261127    clang-24   smatch
arm64                randconfig-r2100-20261127    gcc-15.3.0 cocci
arm64                randconfig-r2102-20261127    gcc-16.2.0 cocci
arm64                randconfig-r2105-20261127    gcc-15.3.0 cocci
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261129    clang-20
csky                  randconfig-1001-20261129    clang-20
csky                  randconfig-2000-20261127    gcc-12.5.0
csky                  randconfig-2000-20261128    gcc-16.2.0
csky                  randconfig-2001-20261127    gcc-12.5.0
csky                  randconfig-2001-20261128    gcc-16.2.0
csky                  randconfig-2200-20261127    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261127    gcc-16.2.0 cocci
csky                 randconfig-r2106-20261127    gcc-10.5.0 cocci
csky                 randconfig-r2107-20261127    gcc-14.4.0 cocci
csky                 randconfig-r2304-20261127    gcc-9.5.0  sparse
csky                 randconfig-r2311-20261127    gcc-11.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261129    gcc-8.5.0
hexagon               randconfig-1001-20261129    gcc-8.5.0
hexagon               randconfig-2000-20261127    gcc-12.5.0
hexagon               randconfig-2000-20261128    gcc-16.2.0
hexagon               randconfig-2001-20261127    gcc-12.5.0
hexagon               randconfig-2001-20261128    gcc-16.2.0
hexagon               randconfig-2200-20261127    clang-24   smatch
hexagon              randconfig-r2109-20261127    gcc-10.5.0 cocci
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261129    clang-22
i386        buildonly-randconfig-1001-20261129    clang-22
i386        buildonly-randconfig-1002-20261129    clang-22
i386        buildonly-randconfig-1003-20261129    clang-22
i386        buildonly-randconfig-1004-20261129    clang-22
i386        buildonly-randconfig-1005-20261129    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261129    clang-22
i386                  randconfig-1001-20261129    clang-22
i386                  randconfig-1002-20261129    clang-22
i386                  randconfig-1003-20261129    clang-22
i386                  randconfig-1004-20261129    clang-22
i386                  randconfig-1005-20261129    clang-22
i386                  randconfig-1006-20261129    clang-22
i386                  randconfig-2000-20261127    gcc-14
i386                  randconfig-2001-20261127    gcc-14
i386                  randconfig-2002-20261127    gcc-14
i386                  randconfig-2003-20261127    gcc-14
i386                  randconfig-2004-20261127    gcc-14
i386                  randconfig-2005-20261127    gcc-14
i386                  randconfig-2100-20261127    clang-22   cocci
i386                  randconfig-2100-20261128    gcc-14     cocci
i386                  randconfig-2101-20261127    clang-22   cocci
i386                  randconfig-2101-20261128    gcc-14     cocci
i386                  randconfig-2102-20261127    clang-22   cocci
i386                  randconfig-2102-20261128    gcc-14     cocci
i386                  randconfig-2103-20261127    clang-22   cocci
i386                  randconfig-2103-20261128    gcc-14     cocci
i386                  randconfig-2104-20261127    clang-22   cocci
i386                  randconfig-2104-20261128    gcc-14     cocci
i386                  randconfig-2105-20261127    clang-22   cocci
i386                  randconfig-2105-20261128    gcc-14     cocci
i386                  randconfig-2200-20261127    gcc-14     smatch
i386                  randconfig-2200-20261128    gcc-14     smatch
i386                  randconfig-2300-20261127    gcc-13     sparse
i386                  randconfig-2300-20261128    gcc-14     sparse
i386                  randconfig-2301-20261127    gcc-13     sparse
i386                  randconfig-2301-20261128    gcc-14     sparse
i386                  randconfig-2302-20261127    gcc-13     sparse
i386                  randconfig-2302-20261128    gcc-14     sparse
i386                 randconfig-r2302-20261127    gcc-9.5.0  sparse
i386                 randconfig-r2303-20261127    gcc-9.5.0  sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261129    gcc-8.5.0
loongarch             randconfig-1001-20261129    gcc-8.5.0
loongarch             randconfig-2000-20261127    clang-24
loongarch             randconfig-2001-20261127    clang-24
loongarch             randconfig-2200-20261127    clang-18   smatch
loongarch            randconfig-r2110-20261127    gcc-10.5.0 cocci
m68k                              alldefconfig    clang-17
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                         m5407c3_defconfig    clang-17
m68k                  randconfig-2000-20261127    gcc-16.2.0
m68k                  randconfig-2001-20261127    gcc-16.2.0
m68k                  randconfig-2200-20261127    gcc-9.5.0  smatch
m68k                 randconfig-r2104-20261127    gcc-16.2.0 cocci
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261127    gcc-16.2.0
microblaze            randconfig-2001-20261127    gcc-16.2.0
microblaze            randconfig-2200-20261127    gcc-16.2.0 smatch
microblaze           randconfig-r2100-20261127    gcc-16.2.0 cocci
microblaze           randconfig-r2108-20261127    gcc-10.5.0 cocci
microblaze           randconfig-r2301-20261127    gcc-9.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    clang-17
mips                           eyeq5_defconfig    clang-17
mips                  randconfig-2000-20261127    gcc-14.4.0
mips                  randconfig-2001-20261127    gcc-14.4.0
mips                  randconfig-2002-20261127    gcc-14.4.0
mips                  randconfig-2200-20261127    clang-24   smatch
mips                 randconfig-r2103-20261127    gcc-15.3.0 cocci
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261129    gcc-8.5.0
nios2                 randconfig-1001-20261129    gcc-8.5.0
nios2                 randconfig-2000-20261127    clang-24
nios2                 randconfig-2001-20261127    clang-24
nios2                 randconfig-2200-20261127    gcc-8.5.0  smatch
nios2                randconfig-r2106-20261127    gcc-14.4.0 cocci
nios2                randconfig-r2307-20261127    gcc-11.5.0 sparse
nios2                randconfig-r2309-20261127    gcc-11.5.0 sparse
nios2                randconfig-r2310-20261127    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261127    gcc-14.4.0
openrisc              randconfig-2001-20261127    gcc-14.4.0
openrisc              randconfig-2002-20261127    gcc-14.4.0
openrisc              randconfig-2200-20261127    gcc-12.5.0 smatch
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261129    gcc-14.4.0
parisc                randconfig-1001-20261129    gcc-14.4.0
parisc                randconfig-2000-20261127    clang-24
parisc                randconfig-2001-20261127    clang-24
parisc                randconfig-2200-20261127    gcc-10.5.0 smatch
parisc               randconfig-r2104-20261127    gcc-15.3.0 cocci
parisc64                             defconfig    clang-24
powerpc                      akebono_defconfig    clang-17
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                         fsp2_defconfig    gcc-16.2.0
powerpc                      kmeter1_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261129    gcc-14.4.0
powerpc               randconfig-1001-20261129    gcc-14.4.0
powerpc               randconfig-2000-20261127    gcc-15.3.0
powerpc               randconfig-2001-20261127    gcc-15.3.0
powerpc               randconfig-2002-20261127    gcc-15.3.0
powerpc               randconfig-2200-20261127    clang-24   smatch
powerpc              randconfig-r2105-20261127    gcc-16.2.0 cocci
powerpc              randconfig-r2107-20261127    gcc-10.5.0 cocci
powerpc              randconfig-r2304-20261127    clang-17   sparse
powerpc                     sam440ep_defconfig    clang-17
powerpc64             randconfig-1000-20261129    gcc-14.4.0
powerpc64             randconfig-1001-20261129    gcc-14.4.0
powerpc64             randconfig-2000-20261127    gcc-15.3.0
powerpc64             randconfig-2001-20261127    gcc-15.3.0
powerpc64             randconfig-2002-20261127    gcc-15.3.0
powerpc64             randconfig-2200-20261127    gcc-15.3.0 smatch
powerpc64            randconfig-r2302-20261127    clang-17   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261129    gcc-15.3.0
riscv                 randconfig-1001-20261129    gcc-15.3.0
riscv                 randconfig-2000-20261127    clang-17
riscv                 randconfig-2001-20261127    clang-17
riscv                 randconfig-2002-20261127    clang-17
riscv                 randconfig-2003-20261127    clang-17
riscv                 randconfig-2004-20261127    clang-17
riscv                 randconfig-2005-20261127    clang-17
riscv                 randconfig-2200-20261127    gcc-13.5.0 smatch
riscv                randconfig-r2305-20261127    clang-17   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261129    gcc-15.3.0
s390                  randconfig-1001-20261129    gcc-15.3.0
s390                  randconfig-2000-20261127    clang-24
s390                  randconfig-2001-20261127    clang-24
s390                  randconfig-2002-20261127    clang-24
s390                  randconfig-2003-20261127    clang-24
s390                  randconfig-2004-20261127    clang-24
s390                  randconfig-2005-20261127    clang-24
s390                  randconfig-2200-20261127    clang-18   smatch
s390                 randconfig-r2101-20261127    gcc-15.3.0 cocci
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                 ecovec24-romimage_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261129    gcc-15.3.0
sh                    randconfig-1001-20261129    gcc-15.3.0
sh                    randconfig-2000-20261127    gcc-12.5.0
sh                    randconfig-2001-20261127    gcc-12.5.0
sh                    randconfig-2002-20261127    gcc-12.5.0
sh                    randconfig-2003-20261127    gcc-12.5.0
sh                    randconfig-2004-20261127    gcc-12.5.0
sh                    randconfig-2005-20261127    gcc-12.5.0
sh                    randconfig-2200-20261127    gcc-16.2.0 smatch
sh                            se7751_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    gcc-16.2.0
sh                             titan_defconfig    clang-17
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261129    gcc-14
sparc                 randconfig-1001-20261129    gcc-14
sparc                 randconfig-2000-20261127    gcc-13.5.0
sparc                 randconfig-2001-20261127    gcc-13.5.0
sparc                 randconfig-2200-20261127    gcc-12.5.0 smatch
sparc                randconfig-r2109-20261127    gcc-14.4.0 cocci
sparc                randconfig-r2308-20261127    gcc-11.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261129    gcc-14
sparc64               randconfig-1001-20261129    gcc-14
sparc64               randconfig-2000-20261127    gcc-13.5.0
sparc64               randconfig-2001-20261127    gcc-13.5.0
sparc64               randconfig-2200-20261127    clang-20   smatch
sparc64              randconfig-r2103-20261127    gcc-16.2.0 cocci
sparc64              randconfig-r2301-20261127    clang-17   sparse
sparc64              randconfig-r2306-20261127    gcc-11.5.0 sparse
um                                alldefconfig    gcc-16.2.0
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261129    gcc-14
um                    randconfig-1001-20261129    gcc-14
um                    randconfig-2000-20261127    gcc-13.5.0
um                    randconfig-2001-20261127    gcc-13.5.0
um                    randconfig-2200-20261127    clang-24   smatch
um                   randconfig-r2111-20261127    gcc-14.4.0 cocci
um                   randconfig-r2300-20261127    clang-17   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261129    gcc-14
x86_64      buildonly-randconfig-1001-20261129    gcc-14
x86_64      buildonly-randconfig-1002-20261129    gcc-14
x86_64      buildonly-randconfig-1003-20261129    gcc-14
x86_64      buildonly-randconfig-1004-20261129    gcc-14
x86_64      buildonly-randconfig-1005-20261129    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261129    clang-22
x86_64                randconfig-1001-20261129    clang-22
x86_64                randconfig-1002-20261129    clang-22
x86_64                randconfig-1003-20261129    clang-22
x86_64                randconfig-1004-20261129    clang-22
x86_64                randconfig-1005-20261129    clang-22
x86_64                randconfig-2000-20261127    gcc-14
x86_64                randconfig-2000-20261128    gcc-14
x86_64                randconfig-2001-20261127    gcc-14
x86_64                randconfig-2001-20261128    gcc-14
x86_64                randconfig-2002-20261127    gcc-14
x86_64                randconfig-2002-20261128    gcc-14
x86_64                randconfig-2003-20261127    gcc-14
x86_64                randconfig-2003-20261128    gcc-14
x86_64                randconfig-2004-20261127    gcc-14
x86_64                randconfig-2004-20261128    gcc-14
x86_64                randconfig-2005-20261127    gcc-14
x86_64                randconfig-2005-20261128    gcc-14
x86_64                randconfig-2100-20261127    clang-22   cocci
x86_64                randconfig-2100-20261128    clang-22   cocci
x86_64                randconfig-2101-20261127    clang-22   cocci
x86_64                randconfig-2101-20261128    clang-22   cocci
x86_64                randconfig-2102-20261127    clang-22   cocci
x86_64                randconfig-2102-20261128    clang-22   cocci
x86_64                randconfig-2103-20261127    clang-22   cocci
x86_64                randconfig-2103-20261128    clang-22   cocci
x86_64                randconfig-2104-20261127    clang-22   cocci
x86_64                randconfig-2104-20261128    clang-22   cocci
x86_64                randconfig-2105-20261127    clang-22   cocci
x86_64                randconfig-2105-20261128    clang-22   cocci
x86_64                randconfig-2200-20261127    gcc-14     smatch
x86_64                randconfig-2300-20261127    gcc-13     sparse
x86_64                randconfig-2300-20261128    gcc-14     sparse
x86_64                randconfig-2301-20261127    gcc-13     sparse
x86_64                randconfig-2301-20261128    gcc-14     sparse
x86_64                randconfig-2302-20261127    gcc-13     sparse
x86_64                randconfig-2302-20261128    gcc-14     sparse
x86_64               randconfig-r2102-20261127    gcc-15.3.0 cocci
x86_64               randconfig-r2111-20261127    gcc-10.5.0 cocci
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
xtensa                randconfig-1000-20261129    gcc-14
xtensa                randconfig-1001-20261129    gcc-14
xtensa                randconfig-2000-20261127    gcc-12.5.0
xtensa                randconfig-2000-20261128    gcc-16.2.0
xtensa                randconfig-2001-20261127    gcc-12.5.0
xtensa                randconfig-2001-20261128    gcc-16.2.0
xtensa                randconfig-2200-20261127    gcc-10.5.0 smatch
xtensa               randconfig-r2300-20261127    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

