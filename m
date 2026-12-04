Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217C7606A322
	for <kexec@archiver.kernel.org>; Fri,  4 Dec 2026 09:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KBvyyknB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=WPzdxcOu;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ci0wbm21
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tAnIjy1nc+rtp8uuokhkaC7ObcXDlvCTrdSnH2wj7qY=; b=KBvyyknBt2LFwf1Pq2PtP+x+Kv
	l6/vMEEtNld+8aM4vxbB6hOJEh7XpZCwoqGv8pD5O0L+GlwCdChac0360W1KelLeyP34UYNYGynXP
	6QRIxNgOe36D5h6G1aFPxDeh02h4wclKfUKOqe25Sf/CiHM2nlALlHxXn8jRhzjXDTP13mRgQr+5V
	7W4ZeEDOGsBzrQbt6A0scQJsz4+tSrgPyliutbyLRT2O7mWX53Q1o1jx+pMIsvYym/WqQoMN1581s
	GVQBe0Yf3gEE2xkN2HT0y+8DlAt8jDQLDofFdxMsZySvJuKcljdKAztAseAAIf/s6ryDfU7z5j4Om
	jrucf6qA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPxW-0000000HQaL-3Jek;
	Fri, 04 Dec 2026 09:52:06 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPxB-0000000HQXM-20RN
	for kexec@bombadil.infradead.org;
	Fri, 04 Dec 2026 09:52:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=tAnIjy1nc+rtp8uuokhkaC7ObcXDlvCTrdSnH2wj7qY=; b=WPzdxcOuna/PN/tGrWZAPlStVU
	KeF7no5YExbsausAShachJJ9uFLRTwp9wP6lehr65OQSz1cunes1XQxf9vzrCOnig0GF7TpuvGaEM
	uqM8A+Tm7x6owOCPeIXWo0LJxaA3dJJRvOwekgCrXC7BiixbeH39HdF4TzkovPSre4Z0Y/ajfBHHV
	klAd0IdWdJwZBrhqgbFOoiUot7x7IaY6pfGa9S9pEOfGqcPM/kbWxGHV7UHeXmlZaiaNQ1DlxVkiA
	11si98pI/0/fHCjJxute0edvb/VS3hq5+LN2Dl5Pur1Nmphtq26e7bZM9CzqMOm9VaU22HLpDTkJc
	qY0cH7TA==;
Received: from mgamail.intel.com ([198.175.65.20])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPx6-0000000EEVE-3XDJ
	for kexec@lists.infradead.org;
	Fri, 04 Dec 2026 09:51:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796377901; x=1827913901;
  h=date:from:to:cc:subject:message-id;
  bh=tAnIjy1nc+rtp8uuokhkaC7ObcXDlvCTrdSnH2wj7qY=;
  b=ci0wbm217kT07ieBbMG+TJchR9HoMpTWV9ZJTExoRJhNkw8iHApaSETQ
   WhAa9nJUsiR9U50Qjlro2o0vxyeBt09arrvfNCYj24Frov3smr5mwV+c2
   ISbCDDf0fWE9UKNvcVi9wq3U9dzWqEMdjWQSTlQnegUwNJDomXn6xiLhS
   OxZjeX7lhuxuJXYBv5Z4V/4jcnSA/SIKRQv9o42A7auISKWNxbvobLxgd
   CkGySjq45o6N6fbFfIVeL3xTPfym5knKJOrm1QbwjGVvDWOC/wBWvy5aJ
   ULmTqpb3CvR/HsJcYDrMQteUlBG2pdJKNDr6GmFSU5yTmkIO3OaKX3ruO
   A==;
X-CSE-ConnectionGUID: A6HCew7RSnGA4rZwVIoQlQ==
X-CSE-MsgGUID: ZHUm843WQeihR2L0KcRFDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5401481"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5401481"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:51:30 -0800
X-CSE-ConnectionGUID: nGMaU1PbTbqsU98cl+jFIw==
X-CSE-MsgGUID: ijOM5mRnRCi67keQMDz74w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14295431"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 04 Dec 2026 01:51:29 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZPws-00000001jtH-0SU5;
	Fri, 04 Dec 2026 09:51:26 +0000
Date: Fri, 04 Dec 2026 17:51:07 +0800
From: kernel test robot <lkp@intel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org
Subject: [liveupdate:liveupdate-7.5] BUILD REGRESSION
 6f8be8fa8e6f98d30949762d4e73cedad280dbdb
Message-ID: <20261204175107.kExv6PS8-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_095142_363160_3820AF21 
X-CRM114-Status: UNSURE (   3.94  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.7 (--)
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git liveupdate-7.5
branch HEAD: 6f8be8fa8e6f98d30949762d4e73cedad280dbdb  selftests/liveupdate: Test ENOTTY for unknown ioctl numbers

Unverified Error/Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261204020625.ag61mSbz-lkp@intel.com

    liveupdate.c:560:37: error: invalid application of 'sizeof' to incomplete type 'struct termios'

Error/Warning ids grouped by kconfigs:

recent_errors
`-- powerpc64-allnoconfig-bpf
    `-- liveupdate.c:error:invalid-application-of-sizeof-to-incomplete-type-struct-termios

elapsed time: 1127m

configs tested: 630
configs skipped: 15

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2000-20261204    gcc-8.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261204    gcc-8.5.0
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2102-20261204    gcc-10.5.0 cocci
alpha                randconfig-r2106-20261204    gcc-10.5.0 cocci
alpha                randconfig-r2301-20261203    clang-22   sparse
alpha                randconfig-r2304-20261204    clang-24   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                      haps_hs_smp_defconfig    clang-17
arc                   randconfig-1000-20261204    gcc-14.4.0
arc                   randconfig-1001-20261204    gcc-14.4.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2000-20261204    gcc-15.3.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2001-20261204    gcc-15.3.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2002-20261204    gcc-15.3.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2003-20261204    gcc-15.3.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2004-20261204    gcc-15.3.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2005-20261204    gcc-15.3.0
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                   randconfig-2200-20261204    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261203    gcc-12.5.0 cocci
arc                  randconfig-r2103-20261203    gcc-8.5.0  cocci
arc                  randconfig-r2105-20261204    clang-24   cocci
arc                  randconfig-r2301-20261203    gcc-11.5.0 sparse
arc                  randconfig-r2304-20261203    clang-22   sparse
arc                  randconfig-r2305-20261204    clang-24   sparse
arc                     vdk_hs38_smp_defconfig    clang-24
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                         clps711x_defconfig    clang-19
arm                                  defconfig    gcc-16.2.0
arm                           exynos_defconfig    clang-24
arm                        imx_v6_v7_defconfig    clang-24
arm                       jornada720_defconfig    clang-24
arm                          lpc32xx_defconfig    clang-17
arm                        multi_v4t_defconfig    clang-19
arm                        multi_v4t_defconfig    clang-24
arm                         multi_v5_defconfig    clang-19
arm                          mv78xx0_defconfig    clang-24
arm                            omap1_defconfig    clang-24
arm                           pxa168_defconfig    clang-24
arm                   randconfig-1000-20261204    gcc-14.4.0
arm                   randconfig-1001-20261204    gcc-14.4.0
arm                   randconfig-1002-20261204    gcc-14.4.0
arm                   randconfig-1003-20261204    gcc-14.4.0
arm                   randconfig-2000-20261203    clang-24
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2001-20261203    clang-24
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2002-20261203    clang-24
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2200-20261203    clang-24   smatch
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm                  randconfig-r2102-20261203    clang-17   cocci
arm                  randconfig-r2102-20261203    gcc-15.3.0 cocci
arm                  randconfig-r2104-20261203    clang-17   cocci
arm                  randconfig-r2104-20261203    gcc-13.5.0 cocci
arm                  randconfig-r2105-20261203    gcc-12.5.0 cocci
arm                  randconfig-r2302-20261204    clang-24   sparse
arm                  randconfig-r2309-20261203    clang-24   sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261204    clang-20
arm64                 randconfig-1001-20261204    clang-20
arm64                 randconfig-1002-20261204    clang-20
arm64                 randconfig-1003-20261204    clang-20
arm64                 randconfig-2000-20261203    clang-24
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261203    clang-24
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261203    clang-24
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2200-20261203    clang-21   smatch
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                randconfig-r2103-20261204    gcc-14.4.0 cocci
arm64                randconfig-r2107-20261204    clang-19   cocci
arm64                randconfig-r2109-20261203    gcc-8.5.0  cocci
arm64                randconfig-r2111-20261204    clang-19   cocci
arm64                randconfig-r2111-20261204    gcc-16.2.0 cocci
arm64                randconfig-r2300-20261203    gcc-12.5.0 sparse
arm64                randconfig-r2302-20261203    clang-22   sparse
arm64                randconfig-r2305-20261203    gcc-9.5.0  sparse
arm64                randconfig-r2306-20261203    clang-22   sparse
arm64                randconfig-r2310-20261203    clang-24   sparse
arm64                randconfig-r2311-20261203    clang-22   sparse
csky                              alldefconfig    gcc-16.2.0
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    clang-24
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261204    clang-20
csky                  randconfig-1001-20261204    clang-20
csky                  randconfig-2000-20261203    clang-24
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2001-20261203    clang-24
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                  randconfig-2200-20261204    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261204    gcc-16.2.0 cocci
csky                 randconfig-r2107-20261204    gcc-10.5.0 cocci
csky                 randconfig-r2109-20261203    gcc-11.5.0 cocci
csky                 randconfig-r2302-20261203    gcc-12.5.0 sparse
csky                 randconfig-r2305-20261203    gcc-11.5.0 sparse
csky                 randconfig-r2311-20261203    gcc-14     sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261204    gcc-11.5.0
hexagon               randconfig-1001-20261204    gcc-11.5.0
hexagon               randconfig-2000-20261203    clang-24
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2001-20261203    clang-24
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon               randconfig-2200-20261204    clang-17   smatch
hexagon              randconfig-r2103-20261203    gcc-12.5.0 cocci
hexagon              randconfig-r2105-20261203    gcc-13.5.0 cocci
hexagon              randconfig-r2105-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2108-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2109-20261204    clang-19   cocci
hexagon              randconfig-r2110-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2300-20261203    clang-22   sparse
hexagon              randconfig-r2302-20261203    clang-22   sparse
hexagon              randconfig-r2305-20261203    clang-24   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261204    gcc-14
i386        buildonly-randconfig-1001-20261204    gcc-14
i386        buildonly-randconfig-1002-20261204    gcc-14
i386        buildonly-randconfig-1003-20261204    gcc-14
i386        buildonly-randconfig-1004-20261204    gcc-14
i386        buildonly-randconfig-1005-20261204    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261204    gcc-14
i386                  randconfig-1001-20261204    gcc-14
i386                  randconfig-1002-20261204    gcc-14
i386                  randconfig-1003-20261204    gcc-14
i386                  randconfig-1004-20261204    gcc-14
i386                  randconfig-1005-20261204    gcc-14
i386                  randconfig-1006-20261204    gcc-14
i386                  randconfig-2000-20261203    gcc-14
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2001-20261203    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2002-20261203    gcc-14
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2003-20261203    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2004-20261203    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2005-20261203    gcc-14
i386                  randconfig-2005-20261204    gcc-14
i386                  randconfig-2100-20261203    gcc-14     cocci
i386                  randconfig-2100-20261204    gcc-14     cocci
i386                  randconfig-2101-20261203    gcc-14     cocci
i386                  randconfig-2101-20261204    gcc-14     cocci
i386                  randconfig-2102-20261203    gcc-14     cocci
i386                  randconfig-2102-20261204    gcc-14     cocci
i386                  randconfig-2103-20261203    gcc-14     cocci
i386                  randconfig-2103-20261204    gcc-14     cocci
i386                  randconfig-2104-20261203    gcc-14     cocci
i386                  randconfig-2104-20261204    gcc-14     cocci
i386                  randconfig-2105-20261203    gcc-14     cocci
i386                  randconfig-2105-20261204    gcc-14     cocci
i386                  randconfig-2200-20261203    gcc-14     smatch
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2300-20261203    gcc-14     sparse
i386                  randconfig-2300-20261204    gcc-14     sparse
i386                  randconfig-2301-20261203    gcc-14     sparse
i386                  randconfig-2301-20261204    gcc-14     sparse
i386                  randconfig-2302-20261203    gcc-14     sparse
i386                  randconfig-2302-20261204    gcc-14     sparse
i386                 randconfig-r2100-20261203    gcc-8.5.0  cocci
i386                 randconfig-r2100-20261204    clang-24   cocci
i386                 randconfig-r2104-20261204    clang-24   cocci
i386                 randconfig-r2107-20261203    gcc-16.2.0 cocci
i386                 randconfig-r2307-20261203    clang-22   sparse
i386                 randconfig-r2308-20261203    clang-22   sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261204    gcc-11.5.0
loongarch             randconfig-1001-20261204    gcc-11.5.0
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch             randconfig-2200-20261204    clang-18   smatch
loongarch            randconfig-r2101-20261203    clang-17   cocci
loongarch            randconfig-r2103-20261203    gcc-13.5.0 cocci
loongarch            randconfig-r2103-20261203    gcc-8.5.0  cocci
loongarch            randconfig-r2105-20261203    clang-24   cocci
loongarch            randconfig-r2111-20261203    clang-22   cocci
loongarch            randconfig-r2307-20261203    clang-20   sparse
loongarch            randconfig-r2308-20261203    gcc-14     sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5249evb_defconfig    clang-17
m68k                         m5307c3_defconfig    clang-24
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                 randconfig-r2100-20261204    gcc-14.4.0 cocci
m68k                 randconfig-r2102-20261203    gcc-12.5.0 cocci
m68k                 randconfig-r2106-20261203    gcc-16.2.0 cocci
m68k                 randconfig-r2107-20261204    gcc-10.5.0 cocci
m68k                 randconfig-r2107-20261204    gcc-16.2.0 cocci
m68k                 randconfig-r2108-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2304-20261203    gcc-8.5.0  sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2000-20261204    gcc-8.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze            randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze           randconfig-r2101-20261204    gcc-16.2.0 cocci
microblaze           randconfig-r2103-20261204    gcc-16.2.0 cocci
microblaze           randconfig-r2109-20261203    clang-22   cocci
microblaze           randconfig-r2110-20261203    gcc-8.5.0  cocci
microblaze           randconfig-r2304-20261203    gcc-12.5.0 sparse
microblaze           randconfig-r2307-20261203    gcc-14     sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                            gcw0_defconfig    clang-24
mips                           malta_defconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    clang-19
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2000-20261204    gcc-15.3.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2001-20261204    gcc-15.3.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2002-20261204    gcc-15.3.0
mips                  randconfig-2200-20261203    clang-17   smatch
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                 randconfig-r2100-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2102-20261203    clang-24   cocci
mips                 randconfig-r2102-20261203    gcc-13.5.0 cocci
mips                 randconfig-r2102-20261204    clang-24   cocci
mips                 randconfig-r2104-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2105-20261203    clang-17   cocci
mips                 randconfig-r2106-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2111-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2300-20261203    clang-22   sparse
mips                 randconfig-r2300-20261203    clang-24   sparse
mips                 randconfig-r2301-20261203    clang-24   sparse
mips                 randconfig-r2303-20261203    gcc-12.5.0 sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261204    gcc-11.5.0
nios2                 randconfig-1001-20261204    gcc-11.5.0
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2200-20261203    gcc-10.5.0 smatch
nios2                 randconfig-2200-20261204    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261203    clang-24   cocci
nios2                randconfig-r2101-20261203    gcc-12.5.0 cocci
nios2                randconfig-r2102-20261203    gcc-8.5.0  cocci
nios2                randconfig-r2105-20261204    gcc-10.5.0 cocci
nios2                randconfig-r2110-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2302-20261203    gcc-9.5.0  sparse
nios2                randconfig-r2303-20261203    gcc-8.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261204    gcc-15.3.0
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261204    gcc-9.5.0  smatch
openrisc             randconfig-r2100-20261203    gcc-15.3.0 cocci
openrisc             randconfig-r2103-20261203    clang-24   cocci
openrisc             randconfig-r2108-20261203    gcc-8.5.0  cocci
openrisc             randconfig-r2109-20261204    gcc-10.5.0 cocci
openrisc             randconfig-r2110-20261203    clang-22   cocci
openrisc             randconfig-r2300-20261204    clang-24   sparse
openrisc             randconfig-r2308-20261203    clang-24   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261204    gcc-9.5.0
parisc                randconfig-1001-20261204    gcc-9.5.0
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2200-20261203    gcc-16.2.0 smatch
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc               randconfig-r2106-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261203    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261204    gcc-8.5.0  cocci
parisc               randconfig-r2110-20261204    clang-19   cocci
parisc               randconfig-r2111-20261203    gcc-16.2.0 cocci
parisc               randconfig-r2301-20261203    gcc-8.5.0  sparse
parisc               randconfig-r2302-20261203    gcc-11.5.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       arches_defconfig    gcc-16.2.0
powerpc                      kmeter1_defconfig    clang-17
powerpc                      kmeter1_defconfig    clang-19
powerpc                      kmeter1_defconfig    clang-24
powerpc                     mvme5100_defconfig    clang-24
powerpc               randconfig-1000-20261204    gcc-9.5.0
powerpc               randconfig-1001-20261204    gcc-9.5.0
powerpc               randconfig-2000-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2001-20261203    gcc-8.5.0
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2002-20261203    gcc-8.5.0
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc               randconfig-2200-20261204    clang-24   smatch
powerpc              randconfig-r2101-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2102-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2104-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2105-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2106-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2106-20261204    clang-19   cocci
powerpc              randconfig-r2106-20261204    gcc-8.5.0  cocci
powerpc              randconfig-r2109-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2111-20261204    gcc-10.5.0 cocci
powerpc              randconfig-r2305-20261203    clang-22   sparse
powerpc              randconfig-r2305-20261203    gcc-8.5.0  sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      sequoia_defconfig    gcc-16.2.0
powerpc                      skiroot_defconfig    clang-24
powerpc                   storcenter_defconfig    clang-19
powerpc                      tqm8540_defconfig    clang-24
powerpc                  xes_mpc85xx_defconfig    clang-19
powerpc64             randconfig-1000-20261204    gcc-9.5.0
powerpc64             randconfig-1001-20261204    gcc-9.5.0
powerpc64             randconfig-2000-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2001-20261203    gcc-8.5.0
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2002-20261203    gcc-8.5.0
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2200-20261203    gcc-8.5.0  smatch
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261203    gcc-13.5.0 cocci
powerpc64            randconfig-r2102-20261204    gcc-14.4.0 cocci
powerpc64            randconfig-r2104-20261203    clang-24   cocci
powerpc64            randconfig-r2108-20261204    clang-19   cocci
powerpc64            randconfig-r2110-20261203    gcc-11.5.0 cocci
powerpc64            randconfig-r2303-20261204    clang-24   sparse
powerpc64            randconfig-r2304-20261203    clang-24   sparse
powerpc64            randconfig-r2310-20261203    clang-22   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261204    gcc-16.2.0
riscv                 randconfig-1001-20261204    gcc-16.2.0
riscv                 randconfig-2000-20261203    clang-22
riscv                 randconfig-2000-20261204    clang-17
riscv                 randconfig-2001-20261203    clang-22
riscv                 randconfig-2001-20261204    clang-17
riscv                 randconfig-2002-20261203    clang-22
riscv                 randconfig-2002-20261204    clang-17
riscv                 randconfig-2003-20261203    clang-22
riscv                 randconfig-2003-20261204    clang-17
riscv                 randconfig-2004-20261203    clang-22
riscv                 randconfig-2004-20261204    clang-17
riscv                 randconfig-2005-20261203    clang-22
riscv                 randconfig-2005-20261204    clang-17
riscv                 randconfig-2200-20261203    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261204    gcc-8.5.0  smatch
riscv                randconfig-r2100-20261203    clang-17   cocci
riscv                randconfig-r2101-20261203    gcc-15.3.0 cocci
riscv                randconfig-r2101-20261204    gcc-10.5.0 cocci
riscv                randconfig-r2103-20261203    clang-17   cocci
riscv                randconfig-r2103-20261204    clang-24   cocci
riscv                randconfig-r2106-20261204    gcc-10.5.0 cocci
riscv                randconfig-r2108-20261203    gcc-11.5.0 cocci
riscv                randconfig-r2111-20261203    gcc-11.5.0 cocci
riscv                randconfig-r2301-20261204    clang-24   sparse
riscv                randconfig-r2306-20261203    clang-20   sparse
riscv                randconfig-r2310-20261203    clang-20   sparse
s390                              alldefconfig    clang-24
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-24
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261204    gcc-16.2.0
s390                  randconfig-1001-20261204    gcc-16.2.0
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2000-20261204    gcc-8.5.0
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2001-20261204    gcc-8.5.0
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2002-20261204    gcc-8.5.0
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2003-20261204    gcc-8.5.0
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2004-20261204    gcc-8.5.0
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2005-20261204    gcc-8.5.0
s390                  randconfig-2200-20261203    clang-17   smatch
s390                  randconfig-2200-20261204    gcc-8.5.0  smatch
s390                 randconfig-r2100-20261203    clang-24   cocci
s390                 randconfig-r2101-20261203    gcc-13.5.0 cocci
s390                 randconfig-r2101-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2101-20261204    clang-24   cocci
s390                 randconfig-r2103-20261204    gcc-10.5.0 cocci
s390                 randconfig-r2105-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2107-20261203    clang-22   cocci
s390                 randconfig-r2107-20261203    gcc-8.5.0  cocci
s390                 randconfig-r2108-20261204    gcc-10.5.0 cocci
s390                 randconfig-r2302-20261203    clang-24   sparse
s390                 randconfig-r2309-20261203    gcc-14     sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         edosk7760_defconfig    gcc-16.2.0
sh                              espt_defconfig    clang-19
sh                                j2_defconfig    clang-17
sh                  kfr2r09-romimage_defconfig    clang-17
sh                           kfr2r09_defconfig    clang-17
sh                    randconfig-1000-20261204    gcc-16.2.0
sh                    randconfig-1001-20261204    gcc-16.2.0
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2000-20261204    gcc-11.5.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2001-20261204    gcc-11.5.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2002-20261204    gcc-11.5.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2003-20261204    gcc-11.5.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2004-20261204    gcc-11.5.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2005-20261204    gcc-11.5.0
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                   randconfig-r2101-20261204    gcc-14.4.0 cocci
sh                   randconfig-r2106-20261203    gcc-11.5.0 cocci
sh                   randconfig-r2110-20261204    gcc-10.5.0 cocci
sh                   randconfig-r2304-20261203    clang-22   sparse
sh                           rsk7201_defconfig    clang-24
sh                       rts7751r2d1_defconfig    clang-17
sh                              sh03_defconfig    clang-24
sh                            sh2007_defconfig    clang-24
sh                             titan_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261204    clang-24
sparc                 randconfig-1001-20261204    clang-24
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc                randconfig-r2104-20261204    gcc-10.5.0 cocci
sparc                randconfig-r2301-20261203    gcc-12.5.0 sparse
sparc                randconfig-r2303-20261203    gcc-11.5.0 sparse
sparc                randconfig-r2305-20261203    gcc-12.5.0 sparse
sparc                randconfig-r2311-20261203    clang-24   sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261204    clang-24
sparc64               randconfig-1001-20261204    clang-24
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2200-20261203    clang-24   smatch
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64              randconfig-r2100-20261204    gcc-10.5.0 cocci
sparc64              randconfig-r2104-20261203    gcc-12.5.0 cocci
sparc64              randconfig-r2104-20261204    gcc-14.4.0 cocci
sparc64              randconfig-r2105-20261203    gcc-15.3.0 cocci
sparc64              randconfig-r2108-20261203    clang-22   cocci
sparc64              randconfig-r2108-20261203    gcc-16.2.0 cocci
sparc64              randconfig-r2110-20261203    gcc-8.5.0  cocci
sparc64              randconfig-r2111-20261203    gcc-11.5.0 cocci
sparc64              randconfig-r2111-20261203    gcc-8.5.0  cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261204    clang-24
um                    randconfig-1001-20261204    clang-24
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2200-20261203    clang-18   smatch
um                    randconfig-2200-20261204    clang-21   smatch
um                   randconfig-r2105-20261204    gcc-14.4.0 cocci
um                   randconfig-r2106-20261203    gcc-11.5.0 cocci
um                   randconfig-r2107-20261203    gcc-8.5.0  cocci
um                   randconfig-r2108-20261204    gcc-10.5.0 cocci
um                   randconfig-r2110-20261203    gcc-11.5.0 cocci
um                   randconfig-r2110-20261203    gcc-16.2.0 cocci
um                   randconfig-r2111-20261204    gcc-10.5.0 cocci
um                   randconfig-r2303-20261203    clang-22   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261204    clang-22
x86_64      buildonly-randconfig-1001-20261204    clang-22
x86_64      buildonly-randconfig-1002-20261204    clang-22
x86_64      buildonly-randconfig-1003-20261204    clang-22
x86_64      buildonly-randconfig-1004-20261204    clang-22
x86_64      buildonly-randconfig-1005-20261204    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261204    clang-22
x86_64                randconfig-1001-20261204    clang-22
x86_64                randconfig-1002-20261204    clang-22
x86_64                randconfig-1003-20261204    clang-22
x86_64                randconfig-1004-20261204    clang-22
x86_64                randconfig-1005-20261204    clang-22
x86_64                randconfig-2000-20261203    gcc-14
x86_64                randconfig-2000-20261204    gcc-14
x86_64                randconfig-2001-20261203    gcc-14
x86_64                randconfig-2001-20261204    gcc-14
x86_64                randconfig-2002-20261203    gcc-14
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2003-20261203    gcc-14
x86_64                randconfig-2003-20261204    gcc-14
x86_64                randconfig-2004-20261203    gcc-14
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2005-20261203    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2100-20261203    clang-22   cocci
x86_64                randconfig-2100-20261204    gcc-14     cocci
x86_64                randconfig-2101-20261203    clang-22   cocci
x86_64                randconfig-2101-20261204    gcc-14     cocci
x86_64                randconfig-2102-20261203    clang-22   cocci
x86_64                randconfig-2102-20261204    gcc-14     cocci
x86_64                randconfig-2103-20261203    clang-22   cocci
x86_64                randconfig-2103-20261204    gcc-14     cocci
x86_64                randconfig-2104-20261203    clang-22   cocci
x86_64                randconfig-2104-20261204    gcc-14     cocci
x86_64                randconfig-2105-20261203    clang-22   cocci
x86_64                randconfig-2105-20261204    gcc-14     cocci
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2200-20261204    clang-22   smatch
x86_64                randconfig-2300-20261203    gcc-14     sparse
x86_64                randconfig-2300-20261204    gcc-14     sparse
x86_64                randconfig-2301-20261203    gcc-14     sparse
x86_64                randconfig-2301-20261204    gcc-14     sparse
x86_64                randconfig-2302-20261203    gcc-14     sparse
x86_64                randconfig-2302-20261204    gcc-14     sparse
x86_64               randconfig-r2102-20261204    gcc-16.2.0 cocci
x86_64               randconfig-r2104-20261203    gcc-15.3.0 cocci
x86_64               randconfig-r2106-20261203    clang-22   cocci
x86_64               randconfig-r2107-20261204    gcc-8.5.0  cocci
x86_64               randconfig-r2108-20261203    gcc-8.5.0  cocci
x86_64               randconfig-r2300-20261203    gcc-8.5.0  sparse
x86_64               randconfig-r2300-20261203    gcc-9.5.0  sparse
x86_64               randconfig-r2301-20261203    clang-22   sparse
x86_64               randconfig-r2303-20261203    clang-22   sparse
x86_64               randconfig-r2303-20261203    gcc-9.5.0  sparse
x86_64               randconfig-r2306-20261203    gcc-14     sparse
x86_64               randconfig-r2310-20261203    gcc-14     sparse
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
xtensa                        common_defconfig    clang-24
xtensa                   nommu_kc705_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261204    clang-24
xtensa                randconfig-1001-20261204    clang-24
xtensa                randconfig-2000-20261203    clang-24
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2001-20261203    clang-24
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa               randconfig-r2103-20261203    gcc-15.3.0 cocci
xtensa               randconfig-r2104-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2107-20261203    gcc-11.5.0 cocci
xtensa               randconfig-r2110-20261204    gcc-10.5.0 cocci
xtensa               randconfig-r2301-20261203    gcc-9.5.0  sparse
xtensa               randconfig-r2302-20261203    gcc-8.5.0  sparse
xtensa               randconfig-r2304-20261203    gcc-11.5.0 sparse
xtensa               randconfig-r2304-20261203    gcc-9.5.0  sparse
xtensa               randconfig-r2311-20261203    clang-20   sparse
xtensa                          virt_defconfig    clang-24

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

