Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48ED6606A329
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 12:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q1ux3G/f;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EbGO2PDU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oQf45Jj2hsqPnROncqPHi6o85J4WPyV0/XsErulvKTM=; b=q1ux3G/fHZjJ1g5TszEh15nDZe
	XNtg9yRyPwO0A2VlVwJZgvbwgsbejwpkXI2PEJkHoHXyKHnNweXxhNubLQxA5iRNR6ptZUxLT/fMh
	aTgzba1CIdPTi8vybs/2W9H7YDpKhlyHF2pWSghw4jGZLiSSM/tHKbLCMu2oCNole8jqn10s8YAVo
	f8LGL1L1mRFEx5duc8Tazj+9Jx/9ZparHi7vh/0tVqLZCVlLW0ULNmaNLSc+/7J8PlreMpvADcZFN
	46UCjZx53EHQxZpw9RTqz1bl6sKBQ2GVGuK+XUbKE14W/a1+5rYb8HNppnqYjU/K/pW3FcYyah1aj
	KM0gOAiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjJJ-0000000BSNB-4BKm;
	Wed, 02 Dec 2026 12:19:46 +0000
Received: from mgamail.intel.com ([192.198.163.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjJH-0000000BSLA-2abC
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 12:19:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796213984; x=1827749984;
  h=date:from:to:cc:subject:message-id;
  bh=oQf45Jj2hsqPnROncqPHi6o85J4WPyV0/XsErulvKTM=;
  b=EbGO2PDUnyorzBVba6TYPXF6K5hizLXsvsJn+FWLJReShEl5oUGqgbJA
   0hLE2njbfTxuRsIYNToHQMh+1fpVKPKjAPsPfEwct3GNvM7rVi+EnbJm0
   9Mu1k69gl5Lix/t5faZ/8nqPk1F3UFhs75jpjEcSPVUuEmkTibsUWMYKO
   IcwzYIbojQdBVmNqEDghyvRpsX8RIkwWv2GA14d4c63/GBri/JpxFlq8Q
   15V9HCD9EmAmmUxVB1l5Rz8Z7U+pColaxtA2l3yFuECxuMeaYXbZllpLs
   Fgqc2T97R7WYJQu9iERWnJxwEUpucCJXDk5JvWnbmU8mUcmjbhiSLOFZ8
   Q==;
X-CSE-ConnectionGUID: QWSP5aykTnuW/ha42Benhw==
X-CSE-MsgGUID: uYuaSL1SQ0SOkBcl0DA1vA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5037010"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5037010"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 04:19:17 -0800
X-CSE-ConnectionGUID: CU3g1A1XRFOrekxtfogO2g==
X-CSE-MsgGUID: T+5tApl3SHCdAL8oDSL7Vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13324989"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 02 Dec 2026 04:19:15 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYjIm-00000001el6-2utd;
	Wed, 02 Dec 2026 12:19:12 +0000
Date: Wed, 02 Dec 2026 20:18:14 +0800
From: kernel test robot <lkp@intel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org
Subject: [liveupdate:kexec-next] BUILD SUCCESS
 294debb81e0c4da5c4ea1ceb9e18316323b9d17a
Message-ID: <20261202201814.BuRHjQvM-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_041943_734012_A20B9E62 
X-CRM114-Status: UNSURE (   3.80  )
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git kexec-next
branch HEAD: 294debb81e0c4da5c4ea1ceb9e18316323b9d17a  Merge branch 'kexec-7.5' into kexec-next

elapsed time: 1415m

configs tested: 634
configs skipped: 15

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261201    gcc-8.5.0
alpha                 randconfig-2000-20261202    gcc-11.5.0
alpha                 randconfig-2001-20261201    gcc-8.5.0
alpha                 randconfig-2001-20261202    gcc-11.5.0
alpha                 randconfig-2200-20261201    gcc-16.2.0 smatch
alpha                 randconfig-2200-20261202    gcc-8.5.0  smatch
alpha                randconfig-r2100-20261201    clang-24   cocci
alpha                randconfig-r2103-20261201    gcc-13.5.0 cocci
alpha                randconfig-r2104-20261202    clang-24   cocci
alpha                randconfig-r2105-20261201    gcc-13.5.0 cocci
alpha                randconfig-r2105-20261201    gcc-14     cocci
alpha                randconfig-r2109-20261202    gcc-16.2.0 cocci
alpha                randconfig-r2301-20261201    clang-20   sparse
alpha                randconfig-r2309-20261201    clang-17   sparse
alpha                randconfig-r2309-20261201    clang-24   sparse
alpha                randconfig-r2310-20261201    clang-17   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-19
arc                               allyesconfig    clang-24
arc                       axs103_smp_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261202    gcc-12.5.0
arc                   randconfig-1001-20261202    gcc-12.5.0
arc                   randconfig-2000-20261201    gcc-8.5.0
arc                   randconfig-2000-20261202    gcc-8.5.0
arc                   randconfig-2001-20261201    gcc-8.5.0
arc                   randconfig-2001-20261202    gcc-8.5.0
arc                   randconfig-2002-20261201    gcc-8.5.0
arc                   randconfig-2002-20261202    gcc-8.5.0
arc                   randconfig-2003-20261201    gcc-8.5.0
arc                   randconfig-2003-20261202    gcc-8.5.0
arc                   randconfig-2004-20261201    gcc-8.5.0
arc                   randconfig-2004-20261202    gcc-8.5.0
arc                   randconfig-2005-20261201    gcc-8.5.0
arc                   randconfig-2005-20261202    gcc-8.5.0
arc                   randconfig-2200-20261202    gcc-8.5.0  smatch
arc                  randconfig-r2104-20261201    gcc-14     cocci
arc                  randconfig-r2105-20261201    clang-24   cocci
arc                  randconfig-r2108-20261202    gcc-16.2.0 cocci
arc                  randconfig-r2301-20261201    gcc-9.5.0  sparse
arc                  randconfig-r2306-20261201    gcc-14     sparse
arc                  randconfig-r2308-20261201    gcc-14.4.0 sparse
arc                  randconfig-r2310-20261201    gcc-14     sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                             qcom_defconfig    clang-20
arm                   randconfig-1000-20261202    gcc-12.5.0
arm                   randconfig-1001-20261202    gcc-12.5.0
arm                   randconfig-1002-20261202    gcc-12.5.0
arm                   randconfig-1003-20261202    gcc-12.5.0
arm                   randconfig-2000-20261201    gcc-10.5.0
arm                   randconfig-2000-20261202    gcc-13.5.0
arm                   randconfig-2001-20261201    gcc-10.5.0
arm                   randconfig-2001-20261202    gcc-13.5.0
arm                   randconfig-2002-20261201    gcc-10.5.0
arm                   randconfig-2002-20261202    gcc-13.5.0
arm                   randconfig-2200-20261201    clang-24   smatch
arm                   randconfig-2200-20261202    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261201    gcc-13.5.0 cocci
arm                  randconfig-r2103-20261201    clang-24   cocci
arm                  randconfig-r2103-20261201    gcc-14     cocci
arm                  randconfig-r2104-20261201    clang-24   cocci
arm                  randconfig-r2105-20261201    clang-24   cocci
arm                  randconfig-r2106-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2109-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2110-20261201    gcc-8.5.0  cocci
arm                  randconfig-r2303-20261201    gcc-10.5.0 sparse
arm                  randconfig-r2306-20261201    gcc-14.4.0 sparse
arm                  randconfig-r2308-20261201    clang-24   sparse
arm                         spear3xx_defconfig    clang-20
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261202    clang-20
arm64                 randconfig-1001-20261202    clang-20
arm64                 randconfig-1002-20261202    clang-20
arm64                 randconfig-1003-20261202    clang-20
arm64                 randconfig-2000-20261201    gcc-10.5.0
arm64                 randconfig-2000-20261202    gcc-13.5.0
arm64                 randconfig-2001-20261201    gcc-10.5.0
arm64                 randconfig-2001-20261202    gcc-13.5.0
arm64                 randconfig-2002-20261201    gcc-10.5.0
arm64                 randconfig-2002-20261202    gcc-13.5.0
arm64                 randconfig-2200-20261201    gcc-8.5.0  smatch
arm64                 randconfig-2200-20261202    clang-19   smatch
arm64                randconfig-r2101-20261201    gcc-14     cocci
arm64                randconfig-r2103-20261201    gcc-13.5.0 cocci
arm64                randconfig-r2109-20261201    gcc-9.5.0  cocci
arm64                randconfig-r2305-20261201    gcc-10.5.0 sparse
arm64                randconfig-r2309-20261201    gcc-14     sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    clang-20
csky                                 defconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261202    clang-20
csky                  randconfig-1001-20261202    clang-20
csky                  randconfig-2000-20261201    clang-22
csky                  randconfig-2000-20261202    clang-24
csky                  randconfig-2001-20261201    clang-22
csky                  randconfig-2001-20261202    clang-24
csky                  randconfig-2200-20261201    gcc-16.2.0 smatch
csky                  randconfig-2200-20261202    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261201    gcc-13.5.0 cocci
csky                 randconfig-r2102-20261201    gcc-14     cocci
csky                 randconfig-r2102-20261202    clang-24   cocci
csky                 randconfig-r2103-20261202    clang-24   cocci
csky                 randconfig-r2106-20261201    gcc-15.3.0 cocci
csky                 randconfig-r2107-20261201    gcc-16.2.0 cocci
csky                 randconfig-r2108-20261201    gcc-11.5.0 cocci
csky                 randconfig-r2111-20261202    gcc-16.2.0 cocci
csky                 randconfig-r2307-20261201    gcc-14.4.0 sparse
csky                 randconfig-r2311-20261201    gcc-14     sparse
csky                 randconfig-r2311-20261201    gcc-14.4.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    gcc-9.5.0
hexagon               randconfig-1000-20261202    gcc-8.5.0
hexagon               randconfig-1001-20261201    gcc-9.5.0
hexagon               randconfig-1001-20261202    gcc-8.5.0
hexagon               randconfig-2000-20261201    clang-22
hexagon               randconfig-2000-20261202    clang-24
hexagon               randconfig-2001-20261201    clang-22
hexagon               randconfig-2001-20261202    clang-24
hexagon               randconfig-2200-20261201    clang-24   smatch
hexagon               randconfig-2200-20261202    clang-17   smatch
hexagon              randconfig-r2100-20261202    clang-24   cocci
hexagon              randconfig-r2101-20261201    clang-24   cocci
hexagon              randconfig-r2102-20261201    gcc-14     cocci
hexagon              randconfig-r2104-20261201    clang-24   cocci
hexagon              randconfig-r2107-20261201    gcc-8.5.0  cocci
hexagon              randconfig-r2108-20261201    gcc-9.5.0  cocci
hexagon              randconfig-r2109-20261202    gcc-16.2.0 cocci
hexagon              randconfig-r2110-20261201    clang-24   cocci
hexagon              randconfig-r2110-20261202    gcc-16.2.0 cocci
hexagon              randconfig-r2301-20261201    gcc-14     sparse
hexagon              randconfig-r2302-20261201    clang-20   sparse
hexagon              randconfig-r2302-20261201    gcc-13.5.0 sparse
hexagon              randconfig-r2302-20261201    gcc-14     sparse
hexagon              randconfig-r2303-20261201    gcc-9.5.0  sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261201    clang-22
i386        buildonly-randconfig-1000-20261202    gcc-14
i386        buildonly-randconfig-1001-20261201    clang-22
i386        buildonly-randconfig-1001-20261202    gcc-14
i386        buildonly-randconfig-1002-20261201    clang-22
i386        buildonly-randconfig-1002-20261202    gcc-14
i386        buildonly-randconfig-1003-20261201    clang-22
i386        buildonly-randconfig-1003-20261202    gcc-14
i386        buildonly-randconfig-1004-20261201    clang-22
i386        buildonly-randconfig-1004-20261202    gcc-14
i386        buildonly-randconfig-1005-20261201    clang-22
i386        buildonly-randconfig-1005-20261202    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261202    gcc-14
i386                  randconfig-1001-20261202    gcc-14
i386                  randconfig-1002-20261202    gcc-14
i386                  randconfig-1003-20261202    gcc-14
i386                  randconfig-1004-20261202    gcc-14
i386                  randconfig-1005-20261202    gcc-14
i386                  randconfig-1006-20261202    gcc-14
i386                  randconfig-2000-20261201    gcc-14
i386                  randconfig-2000-20261202    gcc-14
i386                  randconfig-2001-20261201    gcc-14
i386                  randconfig-2001-20261202    gcc-14
i386                  randconfig-2002-20261201    gcc-14
i386                  randconfig-2002-20261202    gcc-14
i386                  randconfig-2003-20261201    gcc-14
i386                  randconfig-2003-20261202    gcc-14
i386                  randconfig-2004-20261201    gcc-14
i386                  randconfig-2004-20261202    gcc-14
i386                  randconfig-2005-20261201    gcc-14
i386                  randconfig-2005-20261202    gcc-14
i386                  randconfig-2100-20261201    gcc-14     cocci
i386                  randconfig-2101-20261201    gcc-14     cocci
i386                  randconfig-2102-20261201    gcc-14     cocci
i386                  randconfig-2103-20261201    gcc-14     cocci
i386                  randconfig-2104-20261201    gcc-14     cocci
i386                  randconfig-2105-20261201    gcc-14     cocci
i386                  randconfig-2200-20261201    gcc-14     smatch
i386                  randconfig-2200-20261202    clang-22   smatch
i386                  randconfig-2300-20261201    clang-22   sparse
i386                  randconfig-2301-20261201    clang-22   sparse
i386                  randconfig-2302-20261201    clang-22   sparse
i386                 randconfig-r2100-20261201    gcc-14     cocci
i386                 randconfig-r2108-20261201    gcc-15.3.0 cocci
i386                 randconfig-r2111-20261201    gcc-15.3.0 cocci
i386                 randconfig-r2111-20261201    gcc-8.5.0  cocci
i386                 randconfig-r2302-20261201    gcc-10.5.0 sparse
i386                 randconfig-r2304-20261201    gcc-10.5.0 sparse
loongarch                         allmodconfig    clang-19
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    gcc-9.5.0
loongarch             randconfig-1000-20261202    gcc-8.5.0
loongarch             randconfig-1001-20261201    gcc-9.5.0
loongarch             randconfig-1001-20261202    gcc-8.5.0
loongarch             randconfig-2000-20261201    gcc-16.2.0
loongarch             randconfig-2000-20261202    clang-24
loongarch             randconfig-2001-20261201    gcc-16.2.0
loongarch             randconfig-2001-20261202    clang-24
loongarch             randconfig-2200-20261201    clang-19   smatch
loongarch             randconfig-2200-20261202    clang-18   smatch
loongarch            randconfig-r2100-20261201    clang-24   cocci
loongarch            randconfig-r2100-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2103-20261201    clang-24   cocci
loongarch            randconfig-r2104-20261201    gcc-14     cocci
loongarch            randconfig-r2108-20261201    gcc-16.2.0 cocci
loongarch            randconfig-r2108-20261201    gcc-8.5.0  cocci
loongarch            randconfig-r2111-20261201    gcc-9.5.0  cocci
loongarch            randconfig-r2301-20261201    gcc-13.5.0 sparse
loongarch            randconfig-r2303-20261201    clang-20   sparse
loongarch            randconfig-r2307-20261201    clang-24   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                           atari_defconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261201    gcc-8.5.0
m68k                  randconfig-2000-20261202    gcc-11.5.0
m68k                  randconfig-2001-20261201    gcc-8.5.0
m68k                  randconfig-2001-20261202    gcc-11.5.0
m68k                  randconfig-2200-20261201    gcc-9.5.0  smatch
m68k                  randconfig-2200-20261202    gcc-8.5.0  smatch
m68k                 randconfig-r2103-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2109-20261201    gcc-8.5.0  cocci
m68k                 randconfig-r2110-20261201    gcc-15.3.0 cocci
m68k                 randconfig-r2110-20261201    gcc-16.2.0 cocci
m68k                 randconfig-r2307-20261201    gcc-14.4.0 sparse
m68k                 randconfig-r2310-20261201    clang-24   sparse
m68k                           sun3x_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                       mmu_defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261201    gcc-8.5.0
microblaze            randconfig-2000-20261202    gcc-11.5.0
microblaze            randconfig-2001-20261201    gcc-8.5.0
microblaze            randconfig-2001-20261202    gcc-11.5.0
microblaze            randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze           randconfig-r2100-20261201    clang-24   cocci
microblaze           randconfig-r2101-20261201    clang-24   cocci
microblaze           randconfig-r2101-20261201    gcc-14     cocci
microblaze           randconfig-r2102-20261201    clang-24   cocci
microblaze           randconfig-r2107-20261201    gcc-16.2.0 cocci
microblaze           randconfig-r2110-20261201    gcc-9.5.0  cocci
microblaze           randconfig-r2111-20261201    gcc-8.5.0  cocci
microblaze           randconfig-r2300-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2301-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2302-20261201    gcc-10.5.0 sparse
microblaze           randconfig-r2307-20261201    gcc-14     sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                      cu1000-neo_defconfig    gcc-16.2.0
mips                            jazz_defconfig    gcc-16.2.0
mips                      loongson2k_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261201    gcc-16.2.0
mips                  randconfig-2000-20261202    gcc-13.5.0
mips                  randconfig-2001-20261201    gcc-16.2.0
mips                  randconfig-2001-20261202    gcc-13.5.0
mips                  randconfig-2002-20261201    gcc-16.2.0
mips                  randconfig-2002-20261202    gcc-13.5.0
mips                  randconfig-2200-20261201    clang-24   smatch
mips                  randconfig-2200-20261202    gcc-8.5.0  smatch
mips                 randconfig-r2100-20261201    gcc-14     cocci
mips                 randconfig-r2104-20261201    clang-24   cocci
mips                 randconfig-r2105-20261202    clang-24   cocci
mips                 randconfig-r2106-20261201    gcc-9.5.0  cocci
mips                 randconfig-r2108-20261201    clang-24   cocci
mips                 randconfig-r2110-20261201    gcc-9.5.0  cocci
mips                 randconfig-r2111-20261201    gcc-16.2.0 cocci
mips                 randconfig-r2300-20261201    gcc-10.5.0 sparse
mips                 randconfig-r2305-20261201    gcc-13.5.0 sparse
mips                 randconfig-r2306-20261201    clang-17   sparse
mips                 randconfig-r2306-20261202    clang-24   sparse
mips                 randconfig-r2308-20261202    clang-24   sparse
mips                            rs90_defconfig    gcc-16.2.0
mips                         vocore2_defconfig    clang-20
nios2                          10m50_defconfig    clang-20
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1000-20261202    gcc-8.5.0
nios2                 randconfig-1001-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261202    gcc-8.5.0
nios2                 randconfig-2000-20261201    gcc-16.2.0
nios2                 randconfig-2000-20261202    clang-24
nios2                 randconfig-2001-20261201    gcc-16.2.0
nios2                 randconfig-2001-20261202    clang-24
nios2                 randconfig-2200-20261201    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261202    gcc-11.5.0 smatch
nios2                randconfig-r2100-20261201    clang-24   cocci
nios2                randconfig-r2102-20261201    gcc-13.5.0 cocci
nios2                randconfig-r2104-20261201    gcc-16.2.0 cocci
nios2                randconfig-r2109-20261201    gcc-15.3.0 cocci
nios2                randconfig-r2110-20261202    gcc-16.2.0 cocci
nios2                randconfig-r2305-20261201    gcc-9.5.0  sparse
nios2                randconfig-r2311-20261201    clang-24   sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261201    gcc-16.2.0
openrisc              randconfig-2000-20261202    gcc-13.5.0
openrisc              randconfig-2001-20261201    gcc-16.2.0
openrisc              randconfig-2001-20261202    gcc-13.5.0
openrisc              randconfig-2002-20261201    gcc-16.2.0
openrisc              randconfig-2002-20261202    gcc-13.5.0
openrisc              randconfig-2200-20261201    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261202    gcc-15.3.0 smatch
openrisc             randconfig-r2100-20261201    gcc-13.5.0 cocci
openrisc             randconfig-r2102-20261201    clang-24   cocci
openrisc             randconfig-r2102-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2106-20261201    gcc-9.5.0  cocci
openrisc             randconfig-r2106-20261202    gcc-16.2.0 cocci
openrisc             randconfig-r2107-20261202    gcc-16.2.0 cocci
openrisc             randconfig-r2109-20261201    gcc-16.2.0 cocci
openrisc             randconfig-r2111-20261201    gcc-9.5.0  cocci
openrisc             randconfig-r2305-20261201    gcc-14     sparse
openrisc             randconfig-r2308-20261201    clang-17   sparse
openrisc             randconfig-r2310-20261201    gcc-14.4.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261202    gcc-11.5.0
parisc                randconfig-1001-20261202    gcc-11.5.0
parisc                randconfig-2000-20261201    gcc-16.2.0
parisc                randconfig-2000-20261202    clang-24
parisc                randconfig-2001-20261201    gcc-16.2.0
parisc                randconfig-2001-20261202    clang-24
parisc                randconfig-2200-20261201    gcc-10.5.0 smatch
parisc                randconfig-2200-20261202    gcc-9.5.0  smatch
parisc               randconfig-r2101-20261201    clang-24   cocci
parisc               randconfig-r2107-20261201    gcc-15.3.0 cocci
parisc               randconfig-r2110-20261201    gcc-11.5.0 cocci
parisc               randconfig-r2303-20261201    gcc-13.5.0 sparse
parisc               randconfig-r2305-20261201    gcc-10.5.0 sparse
parisc               randconfig-r2311-20261202    clang-24   sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      ksi8560_defconfig    clang-20
powerpc                       ppc44x_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261202    gcc-11.5.0
powerpc               randconfig-1001-20261202    gcc-11.5.0
powerpc               randconfig-2000-20261201    clang-24
powerpc               randconfig-2000-20261202    gcc-8.5.0
powerpc               randconfig-2001-20261201    clang-24
powerpc               randconfig-2001-20261202    gcc-8.5.0
powerpc               randconfig-2002-20261201    clang-24
powerpc               randconfig-2002-20261202    gcc-8.5.0
powerpc               randconfig-2200-20261201    gcc-13.5.0 smatch
powerpc               randconfig-2200-20261202    clang-18   smatch
powerpc              randconfig-r2101-20261201    gcc-16.2.0 cocci
powerpc              randconfig-r2105-20261201    gcc-13.5.0 cocci
powerpc              randconfig-r2107-20261201    gcc-11.5.0 cocci
powerpc              randconfig-r2304-20261201    gcc-14     sparse
powerpc              randconfig-r2304-20261201    gcc-9.5.0  sparse
powerpc64             randconfig-1000-20261202    gcc-11.5.0
powerpc64             randconfig-1001-20261202    gcc-11.5.0
powerpc64             randconfig-2000-20261201    clang-24
powerpc64             randconfig-2000-20261202    gcc-8.5.0
powerpc64             randconfig-2001-20261201    clang-24
powerpc64             randconfig-2001-20261202    gcc-8.5.0
powerpc64             randconfig-2002-20261201    clang-24
powerpc64             randconfig-2002-20261202    gcc-8.5.0
powerpc64             randconfig-2200-20261201    gcc-15.3.0 smatch
powerpc64             randconfig-2200-20261202    clang-17   smatch
powerpc64            randconfig-r2101-20261202    clang-24   cocci
powerpc64            randconfig-r2103-20261201    clang-24   cocci
powerpc64            randconfig-r2106-20261201    gcc-16.2.0 cocci
powerpc64            randconfig-r2107-20261201    gcc-9.5.0  cocci
powerpc64            randconfig-r2300-20261201    gcc-13.5.0 sparse
powerpc64            randconfig-r2302-20261201    gcc-9.5.0  sparse
powerpc64            randconfig-r2304-20261201    gcc-10.5.0 sparse
riscv                             alldefconfig    clang-20
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261202    gcc-12.5.0
riscv                 randconfig-1001-20261202    gcc-12.5.0
riscv                 randconfig-2000-20261201    gcc-8.5.0
riscv                 randconfig-2000-20261202    clang-24
riscv                 randconfig-2001-20261201    gcc-8.5.0
riscv                 randconfig-2001-20261202    clang-24
riscv                 randconfig-2002-20261201    gcc-8.5.0
riscv                 randconfig-2002-20261202    clang-24
riscv                 randconfig-2003-20261201    gcc-8.5.0
riscv                 randconfig-2003-20261202    clang-24
riscv                 randconfig-2004-20261201    gcc-8.5.0
riscv                 randconfig-2004-20261202    clang-24
riscv                 randconfig-2005-20261201    gcc-8.5.0
riscv                 randconfig-2005-20261202    clang-24
riscv                 randconfig-2200-20261201    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261202    gcc-14.4.0 smatch
riscv                randconfig-r2101-20261201    clang-24   cocci
riscv                randconfig-r2102-20261201    clang-24   cocci
riscv                randconfig-r2104-20261201    gcc-13.5.0 cocci
riscv                randconfig-r2106-20261201    gcc-8.5.0  cocci
riscv                randconfig-r2107-20261201    gcc-15.3.0 cocci
riscv                randconfig-r2107-20261201    gcc-8.5.0  cocci
riscv                randconfig-r2110-20261201    gcc-8.5.0  cocci
riscv                randconfig-r2304-20261201    clang-20   sparse
riscv                randconfig-r2304-20261201    gcc-13.5.0 sparse
riscv                randconfig-r2308-20261201    gcc-14.4.0 sparse
riscv                randconfig-r2309-20261201    gcc-14.4.0 sparse
riscv                randconfig-r2310-20261202    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261202    gcc-12.5.0
s390                  randconfig-1001-20261202    gcc-12.5.0
s390                  randconfig-2000-20261201    clang-24
s390                  randconfig-2000-20261202    clang-21
s390                  randconfig-2001-20261201    clang-24
s390                  randconfig-2001-20261202    clang-21
s390                  randconfig-2002-20261201    clang-24
s390                  randconfig-2002-20261202    clang-21
s390                  randconfig-2003-20261201    clang-24
s390                  randconfig-2003-20261202    clang-21
s390                  randconfig-2004-20261201    clang-24
s390                  randconfig-2004-20261202    clang-21
s390                  randconfig-2005-20261201    clang-24
s390                  randconfig-2005-20261202    clang-21
s390                  randconfig-2200-20261201    clang-19   smatch
s390                  randconfig-2200-20261202    gcc-10.5.0 smatch
s390                 randconfig-r2101-20261201    gcc-13.5.0 cocci
s390                 randconfig-r2102-20261201    clang-24   cocci
s390                 randconfig-r2103-20261201    clang-24   cocci
s390                 randconfig-r2104-20261201    clang-24   cocci
s390                 randconfig-r2108-20261201    gcc-16.2.0 cocci
s390                 randconfig-r2108-20261201    gcc-8.5.0  cocci
s390                 randconfig-r2108-20261202    gcc-16.2.0 cocci
s390                 randconfig-r2109-20261201    gcc-9.5.0  cocci
s390                 randconfig-r2111-20261201    gcc-11.5.0 cocci
s390                 randconfig-r2305-20261201    clang-20   sparse
s390                 randconfig-r2306-20261201    clang-24   sparse
s390                 randconfig-r2311-20261201    clang-17   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    gcc-16.2.0
sh                  kfr2r09-romimage_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261202    gcc-12.5.0
sh                    randconfig-1001-20261202    gcc-12.5.0
sh                    randconfig-2000-20261201    gcc-14.4.0
sh                    randconfig-2000-20261202    gcc-16.2.0
sh                    randconfig-2001-20261201    gcc-14.4.0
sh                    randconfig-2001-20261202    gcc-16.2.0
sh                    randconfig-2002-20261201    gcc-14.4.0
sh                    randconfig-2002-20261202    gcc-16.2.0
sh                    randconfig-2003-20261201    gcc-14.4.0
sh                    randconfig-2003-20261202    gcc-16.2.0
sh                    randconfig-2004-20261201    gcc-14.4.0
sh                    randconfig-2004-20261202    gcc-16.2.0
sh                    randconfig-2005-20261201    gcc-14.4.0
sh                    randconfig-2005-20261202    gcc-16.2.0
sh                    randconfig-2200-20261201    gcc-16.2.0 smatch
sh                    randconfig-2200-20261202    gcc-15.3.0 smatch
sh                   randconfig-r2102-20261201    clang-24   cocci
sh                   randconfig-r2104-20261201    clang-24   cocci
sh                   randconfig-r2105-20261201    clang-24   cocci
sh                   randconfig-r2105-20261201    gcc-16.2.0 cocci
sh                   randconfig-r2107-20261201    gcc-9.5.0  cocci
sh                   randconfig-r2109-20261201    gcc-11.5.0 cocci
sh                   randconfig-r2300-20261201    gcc-9.5.0  sparse
sh                   randconfig-r2309-20261201    gcc-14.4.0 sparse
sh                           sdk7780_defconfig    clang-20
sh                           sdk7786_defconfig    gcc-16.2.0
sh                    sh7724_generic_defconfig    gcc-16.2.0
sh                    sh7770_generic_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261201    gcc-14
sparc                 randconfig-1000-20261202    gcc-13
sparc                 randconfig-1001-20261201    gcc-14
sparc                 randconfig-1001-20261202    gcc-13
sparc                 randconfig-2000-20261201    gcc-13
sparc                 randconfig-2000-20261202    gcc-14
sparc                 randconfig-2001-20261201    gcc-13
sparc                 randconfig-2001-20261202    gcc-14
sparc                 randconfig-2200-20261201    gcc-8.5.0  smatch
sparc                 randconfig-2200-20261202    gcc-11.5.0 smatch
sparc                randconfig-r2105-20261201    clang-24   cocci
sparc                randconfig-r2106-20261201    gcc-16.2.0 cocci
sparc                randconfig-r2107-20261202    gcc-16.2.0 cocci
sparc                randconfig-r2110-20261201    gcc-15.3.0 cocci
sparc                randconfig-r2110-20261201    gcc-16.2.0 cocci
sparc                randconfig-r2111-20261201    gcc-15.3.0 cocci
sparc                randconfig-r2306-20261201    gcc-14.4.0 sparse
sparc                randconfig-r2311-20261201    gcc-14.4.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261201    gcc-14
sparc64               randconfig-1000-20261202    gcc-13
sparc64               randconfig-1001-20261201    gcc-14
sparc64               randconfig-1001-20261202    gcc-13
sparc64               randconfig-2000-20261201    gcc-13
sparc64               randconfig-2000-20261202    gcc-14
sparc64               randconfig-2001-20261201    gcc-13
sparc64               randconfig-2001-20261202    gcc-14
sparc64               randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64               randconfig-2200-20261202    gcc-8.5.0  smatch
sparc64              randconfig-r2307-20261201    clang-17   sparse
sparc64              randconfig-r2307-20261202    clang-24   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261201    gcc-14
um                    randconfig-1000-20261202    gcc-13
um                    randconfig-1001-20261201    gcc-14
um                    randconfig-1001-20261202    gcc-13
um                    randconfig-2000-20261201    gcc-13
um                    randconfig-2000-20261202    gcc-14
um                    randconfig-2001-20261201    gcc-13
um                    randconfig-2001-20261202    gcc-14
um                    randconfig-2200-20261201    gcc-14     smatch
um                    randconfig-2200-20261202    gcc-12     smatch
um                   randconfig-r2100-20261201    clang-24   cocci
um                   randconfig-r2103-20261201    gcc-14     cocci
um                   randconfig-r2104-20261201    gcc-13.5.0 cocci
um                   randconfig-r2105-20261201    clang-24   cocci
um                   randconfig-r2106-20261201    gcc-11.5.0 cocci
um                   randconfig-r2106-20261201    gcc-15.3.0 cocci
um                   randconfig-r2108-20261201    gcc-15.3.0 cocci
um                   randconfig-r2109-20261201    gcc-15.3.0 cocci
um                   randconfig-r2111-20261201    clang-24   cocci
um                   randconfig-r2303-20261201    gcc-14     sparse
um                   randconfig-r2310-20261201    gcc-14.4.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261202    gcc-14
x86_64      buildonly-randconfig-1001-20261202    gcc-14
x86_64      buildonly-randconfig-1002-20261202    gcc-14
x86_64      buildonly-randconfig-1003-20261202    gcc-14
x86_64      buildonly-randconfig-1004-20261202    gcc-14
x86_64      buildonly-randconfig-1005-20261202    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261201    clang-22
x86_64                randconfig-1000-20261202    clang-22
x86_64                randconfig-1001-20261201    clang-22
x86_64                randconfig-1001-20261202    clang-22
x86_64                randconfig-1002-20261201    clang-22
x86_64                randconfig-1002-20261202    clang-22
x86_64                randconfig-1003-20261201    clang-22
x86_64                randconfig-1003-20261202    clang-22
x86_64                randconfig-1004-20261201    clang-22
x86_64                randconfig-1004-20261202    clang-22
x86_64                randconfig-1005-20261201    clang-22
x86_64                randconfig-1005-20261202    clang-22
x86_64                randconfig-2000-20261201    gcc-14
x86_64                randconfig-2000-20261202    clang-22
x86_64                randconfig-2001-20261201    gcc-14
x86_64                randconfig-2001-20261202    clang-22
x86_64                randconfig-2002-20261201    gcc-14
x86_64                randconfig-2002-20261202    clang-22
x86_64                randconfig-2003-20261201    gcc-14
x86_64                randconfig-2003-20261202    clang-22
x86_64                randconfig-2004-20261201    gcc-14
x86_64                randconfig-2004-20261202    clang-22
x86_64                randconfig-2005-20261201    gcc-14
x86_64                randconfig-2005-20261202    clang-22
x86_64                randconfig-2100-20261201    clang-22   cocci
x86_64                randconfig-2100-20261202    clang-22   cocci
x86_64                randconfig-2101-20261201    clang-22   cocci
x86_64                randconfig-2101-20261202    clang-22   cocci
x86_64                randconfig-2102-20261201    clang-22   cocci
x86_64                randconfig-2102-20261202    clang-22   cocci
x86_64                randconfig-2103-20261201    clang-22   cocci
x86_64                randconfig-2103-20261202    clang-22   cocci
x86_64                randconfig-2104-20261201    clang-22   cocci
x86_64                randconfig-2104-20261202    clang-22   cocci
x86_64                randconfig-2105-20261201    clang-22   cocci
x86_64                randconfig-2105-20261202    clang-22   cocci
x86_64                randconfig-2200-20261201    gcc-14     smatch
x86_64                randconfig-2200-20261202    clang-22   smatch
x86_64                randconfig-2300-20261201    clang-22   sparse
x86_64                randconfig-2301-20261201    clang-22   sparse
x86_64                randconfig-2302-20261201    clang-22   sparse
x86_64               randconfig-r2105-20261201    gcc-14     cocci
x86_64               randconfig-r2108-20261201    gcc-9.5.0  cocci
x86_64               randconfig-r2111-20261201    gcc-16.2.0 cocci
x86_64               randconfig-r2303-20261201    gcc-10.5.0 sparse
x86_64               randconfig-r2308-20261201    gcc-14     sparse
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
xtensa                randconfig-1000-20261201    gcc-14
xtensa                randconfig-1000-20261202    gcc-13
xtensa                randconfig-1001-20261201    gcc-14
xtensa                randconfig-1001-20261202    gcc-13
xtensa                randconfig-2000-20261201    clang-22
xtensa                randconfig-2000-20261202    clang-24
xtensa                randconfig-2001-20261201    clang-22
xtensa                randconfig-2001-20261202    clang-24
xtensa                randconfig-2200-20261201    gcc-10.5.0 smatch
xtensa                randconfig-2200-20261202    gcc-9.5.0  smatch
xtensa               randconfig-r2102-20261201    gcc-13.5.0 cocci
xtensa               randconfig-r2106-20261201    clang-24   cocci
xtensa               randconfig-r2107-20261201    clang-24   cocci
xtensa               randconfig-r2109-20261201    clang-24   cocci
xtensa               randconfig-r2300-20261201    clang-20   sparse
xtensa               randconfig-r2300-20261201    gcc-14     sparse
xtensa               randconfig-r2309-20261202    clang-24   sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

