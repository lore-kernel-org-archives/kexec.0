Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DA7606A330
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 11:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xOsiTgE4;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J4kXtclB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fBxILCQ/LDr6PbpavNETiJgcHlTNk0RhBffwkcDRxzU=; b=xOsiTgE4mTlkqM+esterjNoETr
	X+HoK9pVDRdGXyhwQBNjNdFCgB4y85SePtGi18D/kjrWSwfJadkkMutM2y+R2brU3aa3K51p33ZP7
	jqQWfeLlohAkfDsAicdh0VvyUQVn9Bs8DGdhPcFLxcOi9DE3/HUbZ31yTRXF6K18ZBE5Z3XfJwtO5
	1zmjWqtz5ThuQfLtysTjO3LcvWvjsMVfSF7K8Ok7eUNqNhn2tk+sL7y+UcTXKgh5yc+A1EsbPn6p7
	QmX4O4syg/qaOmHlqpsdNMfSI+Sg6XKpjdDijtBCz42mFzbQwgsTywFMNneD0lPpwbPSPY4CpOOTI
	wlb2XFTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGBb-0000000BuZA-1OVP;
	Wed, 09 Dec 2026 11:50:15 +0000
Received: from mgamail.intel.com ([198.175.65.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGBY-0000000BuW7-3Bet
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 11:50:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796817012; x=1828353012;
  h=date:from:to:cc:subject:message-id;
  bh=fBxILCQ/LDr6PbpavNETiJgcHlTNk0RhBffwkcDRxzU=;
  b=J4kXtclB7RmOeR+fNZuORe0e3SIY3KJmsZXC96W5AKwbs3r5u8tOL36R
   lfuvHct/1UE0Uzit4SW+n8/NVLnNwgTd0GtHQSmec6k53ms7NOutcgilT
   pKt+P/qJPy0Xb6ivBTDXxccmeMVX8tbsPHx1pgVJ4RdqOhyJ/YMKlu0gT
   WlZ8YwshjAjx2r7+YQn5fKCDPiYDduO+Oc6aLpuCj9TZFS3oTPZOPcKFD
   j6XX2yNuY3L3NYE1QJk+o5qk8rPv7Z3+/DTpXJaIu6sMxue+JnN33/jJQ
   yJYZRVMLzcrtkUmr4zcHcltuoGMdJtDWDUuGo9bg4QwK53Q9wjLtYTj1U
   w==;
X-CSE-ConnectionGUID: pvp5obtKQjWlfGZ4FZnkxw==
X-CSE-MsgGUID: SAVtn3TgRBSD3jHXcY+9Zw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5791385"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5791385"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:50:10 -0800
X-CSE-ConnectionGUID: lXmdAtGiQBeUPmAuBoXpqQ==
X-CSE-MsgGUID: 4cimStaJS5SBj9MO8WLO9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15575828"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 09 Dec 2026 03:50:08 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbGBR-000000002gt-2Pom;
	Wed, 09 Dec 2026 11:50:05 +0000
Date: Wed, 09 Dec 2026 19:49:30 +0800
From: kernel test robot <lkp@intel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org
Subject: [liveupdate:liveupdate-7.5] BUILD SUCCESS
 a478b8f3ad4a31ae8b4e1d97f13768cf82e3e56e
Message-ID: <20261209194930.0n0xXGdH-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_035012_983218_F11342AF 
X-CRM114-Status: UNSURE (   3.52  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -5.2 (-----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git liveupdate-7.5
branch HEAD: a478b8f3ad4a31ae8b4e1d97f13768cf82e3e56e  selftests/liveupdate: include <termios.h> for TCGETS

elapsed time: 1201m

configs tested: 598
configs skipped: 13

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261207    gcc-10.5.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261207    gcc-10.5.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2200-20261207    gcc-10.5.0 smatch
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                randconfig-r2104-20261207    gcc-8.5.0  cocci
alpha                randconfig-r2105-20261207    gcc-8.5.0  cocci
alpha                randconfig-r2108-20261208    clang-22   cocci
alpha                randconfig-r2300-20261207    gcc-14     sparse
alpha                randconfig-r2307-20261208    gcc-15.3.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                             hsdk_defconfig    clang-17
arc                         nsim_700_defconfig    clang-24
arc                   randconfig-2000-20261207    gcc-12.5.0
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2001-20261207    gcc-12.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2002-20261207    gcc-12.5.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2003-20261207    gcc-12.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2004-20261207    gcc-12.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2005-20261207    gcc-12.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2006-20261207    gcc-16.2.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2007-20261207    gcc-16.2.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2200-20261207    gcc-8.5.0  smatch
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                  randconfig-r2100-20261207    gcc-8.5.0  cocci
arc                  randconfig-r2110-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2301-20261208    gcc-16.2.0 sparse
arc                  randconfig-r2311-20261208    clang-24   sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                         clps711x_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                          lpc32xx_defconfig    clang-17
arm                         mvebu_v7_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261207    clang-24
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2001-20261207    clang-24
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2002-20261207    clang-24
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2003-20261207    gcc-16.2.0
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2004-20261207    gcc-16.2.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2005-20261207    gcc-16.2.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2006-20261207    gcc-16.2.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2200-20261207    clang-24   smatch
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                  randconfig-r2300-20261208    clang-22   sparse
arm                  randconfig-r2302-20261207    gcc-14     sparse
arm                         realview_defconfig    clang-17
arm                         spear3xx_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261207    clang-24
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261207    clang-24
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261207    clang-24
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2003-20261207    gcc-8.5.0
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261207    gcc-8.5.0
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261207    gcc-8.5.0
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261207    gcc-8.5.0
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2200-20261207    gcc-8.5.0  smatch
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                randconfig-r2102-20261208    gcc-16.2.0 cocci
arm64                randconfig-r2107-20261208    gcc-13     cocci
arm64                randconfig-r2309-20261208    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    clang-17
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261207    clang-17
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2001-20261207    clang-17
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2002-20261207    gcc-8.5.0
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2003-20261207    gcc-8.5.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2200-20261207    gcc-14.4.0 smatch
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                 randconfig-r2100-20261207    gcc-13.5.0 cocci
csky                 randconfig-r2103-20261207    gcc-15.3.0 cocci
csky                 randconfig-r2104-20261207    gcc-13.5.0 cocci
csky                 randconfig-r2109-20261208    gcc-16.2.0 cocci
csky                 randconfig-r2300-20261208    gcc-11.5.0 sparse
csky                 randconfig-r2302-20261207    clang-22   sparse
csky                 randconfig-r2303-20261208    gcc-11.5.0 sparse
csky                 randconfig-r2303-20261208    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261207    clang-17
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2001-20261207    clang-17
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2002-20261207    gcc-8.5.0
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261207    gcc-8.5.0
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2200-20261207    clang-17   smatch
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon              randconfig-r2103-20261207    gcc-13.5.0 cocci
hexagon              randconfig-r2103-20261207    gcc-8.5.0  cocci
hexagon              randconfig-r2309-20261208    gcc-15.3.0 sparse
hexagon              randconfig-r2310-20261208    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261209    clang-22
i386        buildonly-randconfig-1001-20261209    clang-22
i386        buildonly-randconfig-1002-20261209    clang-22
i386        buildonly-randconfig-1003-20261209    clang-22
i386        buildonly-randconfig-1004-20261209    clang-22
i386        buildonly-randconfig-1005-20261209    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261207    gcc-14
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2001-20261207    gcc-14
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2002-20261207    gcc-14
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2003-20261207    gcc-14
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2004-20261207    gcc-14
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2005-20261207    gcc-14
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2006-20261207    gcc-14
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2007-20261207    gcc-14
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2008-20261207    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2009-20261207    gcc-14
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2010-20261207    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2011-20261207    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2012-20261207    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2100-20261207    clang-22   cocci
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2101-20261207    clang-22   cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2102-20261207    clang-22   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2103-20261207    clang-22   cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2104-20261207    clang-22   cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2105-20261207    clang-22   cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2200-20261207    clang-22   smatch
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2300-20261207    clang-22   sparse
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2301-20261207    clang-22   sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2302-20261207    clang-22   sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                 randconfig-r2102-20261207    gcc-8.5.0  cocci
i386                 randconfig-r2104-20261207    gcc-15.3.0 cocci
i386                 randconfig-r2304-20261208    gcc-11.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-22
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261207    gcc-16.2.0
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261207    gcc-16.2.0
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2002-20261207    gcc-8.5.0
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261207    gcc-8.5.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2200-20261207    clang-24   smatch
loongarch             randconfig-2200-20261208    clang-18   smatch
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch            randconfig-r2100-20261208    gcc-16.2.0 cocci
m68k                              alldefconfig    clang-17
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-22
m68k                                 defconfig    clang-24
m68k                         m5272c3_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261207    gcc-10.5.0
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261207    gcc-10.5.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2200-20261207    gcc-11.5.0 smatch
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
m68k                 randconfig-r2306-20261207    gcc-9.5.0  sparse
m68k                 randconfig-r2310-20261207    gcc-8.5.0  sparse
m68k                 randconfig-r2311-20261207    gcc-9.5.0  sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-22
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261207    gcc-10.5.0
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261207    gcc-10.5.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2200-20261207    gcc-14.4.0 smatch
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze           randconfig-r2107-20261208    clang-22   cocci
microblaze           randconfig-r2301-20261208    gcc-11.5.0 sparse
microblaze           randconfig-r2303-20261208    clang-22   sparse
microblaze           randconfig-r2304-20261208    clang-22   sparse
microblaze           randconfig-r2305-20261207    gcc-14     sparse
microblaze           randconfig-r2306-20261207    gcc-8.5.0  sparse
microblaze           randconfig-r2310-20261207    gcc-9.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-16.2.0
mips                             gpr_defconfig    clang-24
mips                           malta_defconfig    clang-24
mips                         omega2p_defconfig    clang-24
mips                  randconfig-2000-20261207    gcc-16.2.0
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2001-20261207    gcc-16.2.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2002-20261207    gcc-16.2.0
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2200-20261207    gcc-8.5.0  smatch
mips                  randconfig-2200-20261208    clang-17   smatch
mips                 randconfig-r2101-20261208    gcc-16.2.0 cocci
mips                 randconfig-r2105-20261208    gcc-16.2.0 cocci
mips                            rs90_defconfig    clang-17
nios2                             alldefconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-22
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261207    gcc-16.2.0
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2001-20261207    gcc-16.2.0
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2002-20261207    gcc-8.5.0
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261207    gcc-8.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2200-20261207    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                randconfig-r2101-20261207    gcc-13.5.0 cocci
nios2                randconfig-r2108-20261208    gcc-16.2.0 cocci
nios2                randconfig-r2109-20261207    gcc-8.5.0  cocci
nios2                randconfig-r2110-20261207    gcc-8.5.0  cocci
nios2                randconfig-r2308-20261208    clang-24   sparse
nios2                randconfig-r2311-20261208    gcc-15.3.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261207    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261207    gcc-16.2.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261207    gcc-16.2.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2200-20261207    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc             randconfig-r2301-20261208    clang-22   sparse
openrisc             randconfig-r2308-20261207    gcc-9.5.0  sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261207    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2001-20261207    gcc-16.2.0
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2002-20261207    gcc-14.4.0
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2003-20261207    gcc-14.4.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2200-20261207    gcc-16.2.0 smatch
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc               randconfig-r2101-20261207    gcc-15.3.0 cocci
parisc               randconfig-r2106-20261208    gcc-16.2.0 cocci
parisc               randconfig-r2308-20261208    gcc-15.3.0 sparse
parisc               randconfig-r2310-20261208    gcc-15.3.0 sparse
parisc64                             defconfig    clang-22
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       bamboo_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    clang-24
powerpc                   iss476-smp_defconfig    gcc-16.2.0
powerpc                    microwatt_defconfig    clang-24
powerpc                  mpc836x_rdk_defconfig    gcc-16.2.0
powerpc                   mpc885_ads_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261207    gcc-8.5.0
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2001-20261207    gcc-8.5.0
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2002-20261207    gcc-8.5.0
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2003-20261207    gcc-14.4.0
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261207    gcc-14.4.0
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc              randconfig-r2102-20261207    gcc-15.3.0 cocci
powerpc              randconfig-r2111-20261208    gcc-13     cocci
powerpc              randconfig-r2305-20261207    clang-22   sparse
powerpc              randconfig-r2305-20261208    clang-22   sparse
powerpc              randconfig-r2308-20261207    gcc-8.5.0  sparse
powerpc                      tqm8548_defconfig    gcc-16.2.0
powerpc                  xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261207    gcc-8.5.0
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2001-20261207    gcc-8.5.0
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2002-20261207    gcc-8.5.0
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2003-20261207    gcc-14.4.0
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261207    gcc-14.4.0
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64            randconfig-r2102-20261207    gcc-13.5.0 cocci
powerpc64            randconfig-r2106-20261208    clang-22   cocci
powerpc64            randconfig-r2110-20261208    clang-22   cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_virt_defconfig    clang-24
riscv                 randconfig-2000-20261207    gcc-13.5.0
riscv                 randconfig-2000-20261208    clang-17
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2001-20261207    gcc-13.5.0
riscv                 randconfig-2001-20261208    clang-17
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2002-20261207    gcc-13.5.0
riscv                 randconfig-2002-20261208    clang-17
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2003-20261207    gcc-13.5.0
riscv                 randconfig-2003-20261208    clang-17
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2004-20261207    gcc-13.5.0
riscv                 randconfig-2004-20261208    clang-17
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2005-20261207    gcc-13.5.0
riscv                 randconfig-2005-20261208    clang-17
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2006-20261207    gcc-16.2.0
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261207    gcc-16.2.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2200-20261207    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                randconfig-r2107-20261207    gcc-16.2.0 cocci
riscv                randconfig-r2111-20261207    gcc-8.5.0  cocci
riscv                randconfig-r2301-20261207    clang-22   sparse
riscv                randconfig-r2304-20261207    clang-22   sparse
riscv                         rzfive_defconfig    gcc-16.2.0
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-17
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261207    gcc-8.5.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2001-20261207    gcc-8.5.0
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2002-20261207    gcc-8.5.0
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2003-20261207    gcc-8.5.0
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2004-20261207    gcc-8.5.0
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2005-20261207    gcc-8.5.0
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2006-20261207    gcc-16.2.0
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2007-20261207    gcc-16.2.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2200-20261207    gcc-11.5.0 smatch
s390                  randconfig-2200-20261208    clang-24   smatch
s390                 randconfig-r2110-20261208    gcc-13     cocci
s390                 randconfig-r2302-20261208    clang-22   sparse
s390                 randconfig-r2305-20261208    gcc-11.5.0 sparse
s390                 randconfig-r2307-20261208    clang-24   sparse
s390                 randconfig-r2311-20261207    gcc-8.5.0  sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                             hp6xx_defconfig    clang-24
sh                           lboxre2_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261207    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2001-20261207    gcc-16.2.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2002-20261207    gcc-16.2.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2003-20261207    gcc-16.2.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2004-20261207    gcc-16.2.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2005-20261207    gcc-16.2.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2006-20261207    gcc-16.2.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2007-20261207    gcc-16.2.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2200-20261207    gcc-10.5.0 smatch
sh                   randconfig-r2100-20261207    gcc-15.3.0 cocci
sh                   randconfig-r2106-20261208    gcc-13     cocci
sh                   randconfig-r2109-20261208    gcc-13     cocci
sh                   randconfig-r2111-20261208    gcc-16.2.0 cocci
sh                   randconfig-r2302-20261208    gcc-11.5.0 sparse
sh                           rsk7201_defconfig    clang-17
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                            se7721_defconfig    gcc-16.2.0
sh                            se7751_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261207    gcc-14
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2001-20261207    gcc-14
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2002-20261207    gcc-16.2.0
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261207    gcc-16.2.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2200-20261207    gcc-14.4.0 smatch
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                randconfig-r2105-20261207    gcc-13.5.0 cocci
sparc                randconfig-r2105-20261207    gcc-15.3.0 cocci
sparc                randconfig-r2106-20261207    gcc-16.2.0 cocci
sparc                randconfig-r2108-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2110-20261207    gcc-16.2.0 cocci
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261207    gcc-14
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2001-20261207    gcc-14
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2002-20261207    gcc-16.2.0
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261207    gcc-16.2.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2200-20261207    gcc-15.3.0 smatch
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64              randconfig-r2104-20261208    gcc-16.2.0 cocci
sparc64              randconfig-r2111-20261208    clang-22   cocci
sparc64              randconfig-r2302-20261208    gcc-16.2.0 sparse
sparc64              randconfig-r2305-20261208    gcc-16.2.0 sparse
sparc64              randconfig-r2309-20261207    gcc-8.5.0  sparse
um                                alldefconfig    gcc-16.2.0
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261207    gcc-14
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2001-20261207    gcc-14
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2002-20261207    gcc-16.2.0
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2003-20261207    gcc-16.2.0
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2200-20261207    clang-24   smatch
um                    randconfig-2200-20261208    gcc-14     smatch
um                   randconfig-r2107-20261208    gcc-16.2.0 cocci
um                   randconfig-r2304-20261207    gcc-14     sparse
um                   randconfig-r2306-20261208    gcc-15.3.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261209    clang-22
x86_64      buildonly-randconfig-1001-20261209    clang-22
x86_64      buildonly-randconfig-1002-20261209    clang-22
x86_64      buildonly-randconfig-1003-20261209    clang-22
x86_64      buildonly-randconfig-1004-20261209    clang-22
x86_64      buildonly-randconfig-1005-20261209    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261207    gcc-14
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    clang-23
x86_64                randconfig-2001-20261207    gcc-14
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    clang-23
x86_64                randconfig-2002-20261207    gcc-14
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2002-20261208    clang-23
x86_64                randconfig-2003-20261207    gcc-14
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-23
x86_64                randconfig-2004-20261207    gcc-14
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-23
x86_64                randconfig-2005-20261207    gcc-14
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-23
x86_64                randconfig-2006-20261207    gcc-12
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2007-20261207    gcc-12
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2008-20261207    gcc-12
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2009-20261207    gcc-12
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2010-20261207    gcc-12
x86_64                randconfig-2010-20261208    clang-22
x86_64                randconfig-2011-20261207    gcc-12
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2100-20261207    gcc-13     cocci
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261207    gcc-13     cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261207    gcc-13     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261207    gcc-13     cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261207    gcc-13     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261207    gcc-13     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2200-20261207    gcc-14     smatch
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2300-20261207    clang-22   sparse
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2301-20261207    clang-22   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2302-20261207    clang-22   sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64               randconfig-r2108-20261208    gcc-13     cocci
x86_64               randconfig-r2109-20261207    gcc-16.2.0 cocci
x86_64               randconfig-r2109-20261208    clang-22   cocci
x86_64               randconfig-r2111-20261207    gcc-16.2.0 cocci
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
xtensa                randconfig-2000-20261207    clang-17
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2001-20261207    clang-17
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2002-20261207    gcc-16.2.0
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2003-20261207    gcc-16.2.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2200-20261207    gcc-16.2.0 smatch
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa               randconfig-r2101-20261207    gcc-8.5.0  cocci
xtensa               randconfig-r2103-20261208    gcc-16.2.0 cocci
xtensa               randconfig-r2106-20261207    gcc-8.5.0  cocci
xtensa               randconfig-r2107-20261207    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261207    gcc-16.2.0 cocci
xtensa               randconfig-r2309-20261207    gcc-9.5.0  sparse
xtensa                     xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

