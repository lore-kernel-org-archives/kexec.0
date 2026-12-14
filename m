Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59974606A6AA
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 13:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=au5dEaIZ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZM+HNj1s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EXKIeUj/GxsryhSQ/z5ipsNGDT+VY/9SvPmEivLzh60=; b=au5dEaIZ5bmAcxnj+uNCF4hDfG
	RvX8PAIqBLtTLai/zfotTUZL6k+PwU6pk8rfgMyDqCrYFk2YimCixXulknepYNhuMkdsfT+Uu5bpg
	XNS17ZYjBiXZ8T9IpnLHr/SZ7+ORxG2fm8nrTpxXy8lJMIASyaogPZG6VO4U7NYBhdqYiMvUKOUwV
	ULuy0/up53O8OWPOHkonRNtdhNO3CHiSvjPdnevL5iQDFoyEfTCsjbD5evIXU2Q965L6REOuz0xLh
	8p04f9qDYbJx3uNpeTWMd1ckVMbJTswG5OmGTMhYGiQb3a5HhowlY8Os1L/+aT8oz3gTLlEgiFGKh
	NpGH/4fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5qB-00000007bi9-1nJ2;
	Mon, 14 Dec 2026 13:11:43 +0000
Received: from mgamail.intel.com ([198.175.65.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5pw-00000007bUz-2hQ7
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 13:11:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797253889; x=1828789889;
  h=date:from:to:cc:subject:message-id;
  bh=EXKIeUj/GxsryhSQ/z5ipsNGDT+VY/9SvPmEivLzh60=;
  b=ZM+HNj1skoH93wkqAH6yS9n4mxBxg4PZvTpZ+MJTFydE7N8PLvnDLQ8W
   99f9PPCV+5Mp/sDZrO7UqadYPGHL8rgrwe0Bh+Oc4at6ZeVJ7II1YIniu
   t/0gAwutmqbUmh8ktuOaRmxOEnXE5DYtnbKuSM0c4hx4YVmnU61ezf11D
   a3NYA49tmId3uFr9DMVyrToMcORtFERmn3vwn4tGNx1v3U1FH53HziBgx
   ezKuMEbTcdipSeGwnE57CvICZECAbmbBUICWffY8AKPP5v4KmJ3xPLq+R
   6JRGtHZ+Tw+wphjI3Am2CMO3qYIJqoN8mNUsfBRoh3T3SB+KXtqBKXrfb
   g==;
X-CSE-ConnectionGUID: qFfhNvxuR7G+OIRGXw8fAw==
X-CSE-MsgGUID: G+fYyg38RyKQ2ApYAapzLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6346518"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6346518"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:11:28 -0800
X-CSE-ConnectionGUID: oCbJhI8jSbiMHb+kKsrTag==
X-CSE-MsgGUID: e1T/c9KcTQOJZgOaX9IO3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16422953"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 14 Dec 2026 05:11:26 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd5ps-00000000Gnr-006F;
	Mon, 14 Dec 2026 13:11:24 +0000
Date: Mon, 14 Dec 2026 21:11:16 +0800
From: kernel test robot <lkp@intel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org
Subject: [liveupdate:next] BUILD SUCCESS
 eb2bbbace3214933ce0405da2a099185b66054b2
Message-ID: <20261214211116.qk3TCVSz-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051128_780275_ED6D1AC2 
X-CRM114-Status: UNSURE (   3.37  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -6.0 (------)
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git next
branch HEAD: eb2bbbace3214933ce0405da2a099185b66054b2  Merge branch 'luo-internal-api' into next

elapsed time: 1574m

configs tested: 447
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261213    gcc-15.3.0
alpha        randconfig-2001-20261213    gcc-15.3.0
alpha        randconfig-2200-20261213    gcc-15.3.0 smatch
alpha       randconfig-r2103-20261213    gcc-8.5.0  cocci
alpha       randconfig-r2107-20261213    gcc-8.5.0  cocci
alpha       randconfig-r2305-20261213    gcc-13.5.0 sparse
alpha       randconfig-r2311-20261214    gcc-16.2.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261213    gcc-11.5.0
arc          randconfig-2000-20261214    gcc-8.5.0
arc          randconfig-2001-20261213    gcc-11.5.0
arc          randconfig-2001-20261214    gcc-8.5.0
arc          randconfig-2002-20261213    gcc-11.5.0
arc          randconfig-2002-20261214    gcc-8.5.0
arc          randconfig-2003-20261213    gcc-11.5.0
arc          randconfig-2003-20261214    gcc-8.5.0
arc          randconfig-2004-20261213    gcc-11.5.0
arc          randconfig-2004-20261214    gcc-8.5.0
arc          randconfig-2005-20261213    gcc-11.5.0
arc          randconfig-2005-20261214    gcc-8.5.0
arc          randconfig-2006-20261213    clang-24
arc          randconfig-2006-20261213    gcc-9.5.0
arc          randconfig-2006-20261214    gcc-8.5.0
arc          randconfig-2007-20261213    clang-24
arc          randconfig-2007-20261213    gcc-15.3.0
arc          randconfig-2007-20261214    gcc-8.5.0
arc          randconfig-2200-20261213    gcc-15.3.0 smatch
arc          randconfig-2200-20261214    gcc-16.2.0 smatch
arc         randconfig-r2104-20261214    gcc-9.5.0  cocci
arm                         defconfig    clang-20
arm          randconfig-2000-20261213    gcc-12.5.0
arm          randconfig-2000-20261214    gcc-11.5.0
arm          randconfig-2001-20261213    gcc-12.5.0
arm          randconfig-2001-20261214    gcc-11.5.0
arm          randconfig-2002-20261213    gcc-12.5.0
arm          randconfig-2002-20261214    gcc-11.5.0
arm          randconfig-2003-20261213    clang-24
arm          randconfig-2003-20261214    gcc-8.5.0
arm          randconfig-2004-20261213    clang-24
arm          randconfig-2004-20261214    gcc-8.5.0
arm          randconfig-2005-20261213    clang-24
arm          randconfig-2005-20261213    gcc-10.5.0
arm          randconfig-2005-20261214    gcc-8.5.0
arm          randconfig-2006-20261213    clang-24
arm          randconfig-2006-20261214    gcc-8.5.0
arm          randconfig-2200-20261213    gcc-13.5.0 smatch
arm         randconfig-r2104-20261214    clang-24   cocci
arm         randconfig-r2106-20261214    gcc-9.5.0  cocci
arm         randconfig-r2309-20261213    clang-17   sparse
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261213    gcc-12.5.0
arm64        randconfig-2000-20261214    gcc-11.5.0
arm64        randconfig-2001-20261213    gcc-12.5.0
arm64        randconfig-2001-20261214    gcc-11.5.0
arm64        randconfig-2002-20261213    gcc-12.5.0
arm64        randconfig-2002-20261214    gcc-11.5.0
arm64        randconfig-2003-20261213    gcc-11.5.0
arm64        randconfig-2004-20261213    gcc-11.5.0
arm64        randconfig-2005-20261213    gcc-11.5.0
arm64        randconfig-2006-20261213    gcc-11.5.0
arm64        randconfig-2200-20261213    gcc-16.2.0 smatch
arm64       randconfig-r2102-20261213    gcc-10.5.0 cocci
arm64       randconfig-r2106-20261213    clang-17   cocci
arm64       randconfig-r2108-20261214    gcc-9.5.0  cocci
arm64       randconfig-r2111-20261213    gcc-8.5.0  cocci
arm64       randconfig-r2307-20261213    clang-17   sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261213    gcc-13.5.0
csky         randconfig-2000-20261214    gcc-14.4.0
csky         randconfig-2001-20261213    gcc-13.5.0
csky         randconfig-2001-20261214    gcc-14.4.0
csky         randconfig-2002-20261213    gcc-11.5.0
csky         randconfig-2003-20261213    gcc-11.5.0
csky         randconfig-2200-20261213    gcc-16.2.0 smatch
csky        randconfig-r2106-20261213    gcc-16.2.0 cocci
csky        randconfig-r2111-20261214    gcc-9.5.0  cocci
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261213    gcc-13.5.0
hexagon      randconfig-2000-20261214    gcc-14.4.0
hexagon      randconfig-2001-20261213    gcc-13.5.0
hexagon      randconfig-2001-20261214    gcc-14.4.0
hexagon      randconfig-2002-20261213    clang-17
hexagon      randconfig-2002-20261214    clang-18
hexagon      randconfig-2003-20261213    clang-17
hexagon      randconfig-2003-20261214    clang-18
hexagon      randconfig-2200-20261213    clang-24   smatch
hexagon      randconfig-2200-20261214    clang-24   smatch
hexagon     randconfig-r2103-20261214    clang-24   cocci
hexagon     randconfig-r2110-20261214    gcc-9.5.0  cocci
i386                        defconfig    clang-23
i386         randconfig-2000-20261213    clang-23
i386         randconfig-2000-20261213    gcc-14
i386         randconfig-2000-20261214    gcc-14
i386         randconfig-2001-20261213    clang-23
i386         randconfig-2001-20261213    gcc-14
i386         randconfig-2001-20261214    gcc-14
i386         randconfig-2002-20261213    gcc-14
i386         randconfig-2002-20261214    gcc-14
i386         randconfig-2003-20261213    clang-23
i386         randconfig-2003-20261213    gcc-14
i386         randconfig-2003-20261214    gcc-14
i386         randconfig-2004-20261213    clang-23
i386         randconfig-2004-20261213    gcc-14
i386         randconfig-2004-20261214    gcc-14
i386         randconfig-2005-20261213    gcc-14
i386         randconfig-2005-20261214    gcc-14
i386         randconfig-2006-20261213    clang-23
i386         randconfig-2006-20261214    gcc-14
i386         randconfig-2007-20261213    clang-23
i386         randconfig-2007-20261214    gcc-14
i386         randconfig-2008-20261213    clang-23
i386         randconfig-2008-20261214    gcc-14
i386         randconfig-2009-20261213    clang-23
i386         randconfig-2009-20261214    gcc-14
i386         randconfig-2010-20261213    clang-23
i386         randconfig-2010-20261213    gcc-14
i386         randconfig-2010-20261214    gcc-14
i386         randconfig-2011-20261213    clang-23
i386         randconfig-2011-20261214    gcc-14
i386         randconfig-2012-20261213    clang-23
i386         randconfig-2012-20261213    gcc-14
i386         randconfig-2012-20261214    gcc-14
i386         randconfig-2100-20261213    clang-23   cocci
i386         randconfig-2100-20261214    clang-23   cocci
i386         randconfig-2101-20261213    clang-23   cocci
i386         randconfig-2101-20261214    clang-23   cocci
i386         randconfig-2102-20261213    clang-23   cocci
i386         randconfig-2102-20261214    clang-23   cocci
i386         randconfig-2103-20261213    clang-23   cocci
i386         randconfig-2103-20261214    clang-23   cocci
i386         randconfig-2104-20261213    clang-23   cocci
i386         randconfig-2104-20261214    clang-23   cocci
i386         randconfig-2105-20261213    clang-23   cocci
i386         randconfig-2105-20261214    clang-23   cocci
i386         randconfig-2200-20261213    gcc-13     smatch
i386         randconfig-2300-20261213    clang-23   sparse
i386         randconfig-2300-20261214    clang-23   sparse
i386         randconfig-2301-20261213    clang-23   sparse
i386         randconfig-2301-20261214    clang-23   sparse
i386         randconfig-2302-20261213    clang-23   sparse
i386         randconfig-2302-20261214    clang-23   sparse
i386        randconfig-r2101-20261214    clang-24   cocci
i386        randconfig-r2107-20261213    clang-17   cocci
i386        randconfig-r2309-20261213    clang-22   sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261213    gcc-11.5.0
loongarch    randconfig-2000-20261214    gcc-8.5.0
loongarch    randconfig-2001-20261213    gcc-11.5.0
loongarch    randconfig-2001-20261214    gcc-8.5.0
loongarch    randconfig-2002-20261213    clang-17
loongarch    randconfig-2002-20261214    clang-18
loongarch    randconfig-2003-20261213    clang-17
loongarch    randconfig-2003-20261214    clang-18
loongarch    randconfig-2200-20261213    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261214    clang-18   smatch
loongarch   randconfig-r2101-20261213    gcc-8.5.0  cocci
loongarch   randconfig-r2101-20261214    gcc-9.5.0  cocci
loongarch   randconfig-r2102-20261214    clang-24   cocci
loongarch   randconfig-r2105-20261214    clang-24   cocci
loongarch   randconfig-r2109-20261214    gcc-9.5.0  cocci
loongarch   randconfig-r2300-20261213    gcc-16.2.0 sparse
loongarch   randconfig-r2306-20261213    clang-24   sparse
loongarch   randconfig-r2306-20261214    gcc-16.2.0 sparse
loongarch   randconfig-r2309-20261214    gcc-16.2.0 sparse
m68k                        defconfig    clang-22
m68k               m5249evb_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261213    gcc-15.3.0
m68k         randconfig-2001-20261213    gcc-15.3.0
m68k         randconfig-2200-20261213    gcc-8.5.0  smatch
m68k        randconfig-r2105-20261213    gcc-8.5.0  cocci
m68k        randconfig-r2108-20261213    gcc-8.5.0  cocci
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261213    gcc-15.3.0
microblaze   randconfig-2001-20261213    gcc-15.3.0
microblaze   randconfig-2200-20261213    gcc-11.5.0 smatch
microblaze  randconfig-r2100-20261213    gcc-8.5.0  cocci
microblaze  randconfig-r2102-20261213    gcc-8.5.0  cocci
microblaze  randconfig-r2108-20261213    clang-17   cocci
microblaze  randconfig-r2301-20261213    gcc-8.5.0  sparse
microblaze  randconfig-r2310-20261214    gcc-16.2.0 sparse
mips                  malta_defconfig    gcc-16.2.0
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips         randconfig-2000-20261213    clang-24
mips         randconfig-2000-20261214    clang-17
mips         randconfig-2001-20261213    clang-24
mips         randconfig-2001-20261214    clang-17
mips         randconfig-2002-20261213    clang-24
mips         randconfig-2002-20261214    clang-17
mips         randconfig-2200-20261213    gcc-9.5.0  smatch
mips        randconfig-r2100-20261214    clang-24   cocci
mips        randconfig-r2109-20261213    clang-17   cocci
mips        randconfig-r2302-20261213    clang-23   sparse
mips        randconfig-r2302-20261213    gcc-16.2.0 sparse
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261213    gcc-11.5.0
nios2        randconfig-2000-20261214    gcc-8.5.0
nios2        randconfig-2001-20261213    gcc-11.5.0
nios2        randconfig-2001-20261214    gcc-8.5.0
nios2        randconfig-2002-20261213    clang-17
nios2        randconfig-2002-20261214    clang-18
nios2        randconfig-2003-20261213    clang-17
nios2        randconfig-2003-20261214    clang-18
nios2        randconfig-2200-20261213    gcc-11.5.0 smatch
nios2        randconfig-2200-20261214    gcc-8.5.0  smatch
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261213    clang-24
openrisc     randconfig-2000-20261214    clang-17
openrisc     randconfig-2001-20261213    clang-24
openrisc     randconfig-2001-20261214    clang-17
openrisc     randconfig-2002-20261213    clang-24
openrisc     randconfig-2002-20261214    clang-17
openrisc     randconfig-2200-20261213    gcc-11.5.0 smatch
openrisc     randconfig-2200-20261214    gcc-16.2.0 smatch
openrisc    randconfig-r2303-20261213    clang-23   sparse
openrisc    randconfig-r2305-20261213    clang-23   sparse
openrisc    randconfig-r2306-20261213    clang-22   sparse
openrisc    randconfig-r2307-20261214    gcc-16.2.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261213    gcc-11.5.0
parisc       randconfig-2000-20261214    gcc-8.5.0
parisc       randconfig-2001-20261213    gcc-11.5.0
parisc       randconfig-2001-20261214    gcc-8.5.0
parisc       randconfig-2002-20261213    gcc-16.2.0
parisc       randconfig-2002-20261214    gcc-8.5.0
parisc       randconfig-2003-20261213    gcc-16.2.0
parisc       randconfig-2003-20261214    gcc-8.5.0
parisc       randconfig-2200-20261213    gcc-13.5.0 smatch
parisc       randconfig-2200-20261214    gcc-10.5.0 smatch
parisc      randconfig-r2107-20261214    gcc-9.5.0  cocci
parisc      randconfig-r2110-20261213    gcc-11.5.0 cocci
parisc64                    defconfig    clang-22
powerpc             ep8248e_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261213    clang-21
powerpc      randconfig-2000-20261213    gcc-8.5.0
powerpc      randconfig-2000-20261214    gcc-8.5.0
powerpc      randconfig-2001-20261213    clang-21
powerpc      randconfig-2001-20261214    gcc-8.5.0
powerpc      randconfig-2002-20261213    clang-17
powerpc      randconfig-2002-20261213    clang-21
powerpc      randconfig-2002-20261214    gcc-8.5.0
powerpc      randconfig-2003-20261213    gcc-16.2.0
powerpc      randconfig-2003-20261214    gcc-8.5.0
powerpc      randconfig-2004-20261213    gcc-16.2.0
powerpc      randconfig-2004-20261214    gcc-8.5.0
powerpc      randconfig-2200-20261213    clang-24   smatch
powerpc             redwood_defconfig    gcc-16.2.0
powerpc             tqm8541_defconfig    gcc-16.2.0
powerpc64                alldefconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261213    clang-21
powerpc64    randconfig-2000-20261213    gcc-14.4.0
powerpc64    randconfig-2000-20261214    gcc-8.5.0
powerpc64    randconfig-2001-20261213    clang-21
powerpc64    randconfig-2001-20261213    clang-23
powerpc64    randconfig-2001-20261214    gcc-8.5.0
powerpc64    randconfig-2002-20261213    clang-21
powerpc64    randconfig-2002-20261214    gcc-8.5.0
powerpc64    randconfig-2003-20261213    gcc-16.2.0
powerpc64    randconfig-2003-20261214    gcc-8.5.0
powerpc64    randconfig-2004-20261213    gcc-16.2.0
powerpc64    randconfig-2004-20261214    gcc-8.5.0
powerpc64    randconfig-2200-20261213    gcc-12.5.0 smatch
powerpc64   randconfig-r2100-20261214    gcc-9.5.0  cocci
powerpc64   randconfig-r2104-20261213    clang-17   cocci
powerpc64   randconfig-r2310-20261213    clang-17   sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261213    gcc-8.5.0
riscv        randconfig-2000-20261214    clang-20
riscv        randconfig-2001-20261213    gcc-8.5.0
riscv        randconfig-2001-20261214    clang-20
riscv        randconfig-2002-20261213    gcc-8.5.0
riscv        randconfig-2002-20261214    clang-20
riscv        randconfig-2003-20261213    gcc-8.5.0
riscv        randconfig-2003-20261214    clang-20
riscv        randconfig-2004-20261213    gcc-8.5.0
riscv        randconfig-2004-20261214    clang-20
riscv        randconfig-2005-20261213    gcc-8.5.0
riscv        randconfig-2005-20261214    clang-20
riscv        randconfig-2006-20261213    clang-24
riscv        randconfig-2006-20261214    gcc-13.5.0
riscv        randconfig-2007-20261213    clang-24
riscv        randconfig-2007-20261214    gcc-13.5.0
riscv        randconfig-2200-20261213    clang-24   smatch
riscv        randconfig-2200-20261214    gcc-8.5.0  smatch
riscv       randconfig-r2111-20261213    clang-17   cocci
riscv       randconfig-r2307-20261213    clang-22   sparse
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261213    clang-17
s390         randconfig-2000-20261213    gcc-8.5.0
s390         randconfig-2001-20261213    clang-17
s390         randconfig-2001-20261213    clang-24
s390         randconfig-2002-20261213    clang-17
s390         randconfig-2003-20261213    clang-17
s390         randconfig-2003-20261213    gcc-8.5.0
s390         randconfig-2004-20261213    clang-17
s390         randconfig-2004-20261213    gcc-16.2.0
s390         randconfig-2005-20261213    clang-17
s390         randconfig-2005-20261213    clang-21
s390         randconfig-2006-20261213    clang-24
s390         randconfig-2006-20261214    gcc-13.5.0
s390         randconfig-2007-20261213    clang-24
s390         randconfig-2007-20261214    gcc-13.5.0
s390         randconfig-2200-20261214    gcc-13.5.0 smatch
s390        randconfig-r2101-20261213    clang-17   cocci
s390        randconfig-r2105-20261213    gcc-14.4.0 cocci
s390        randconfig-r2311-20261213    clang-22   sparse
sh                          defconfig    gcc-14
sh           randconfig-2000-20261213    gcc-13.5.0
sh           randconfig-2001-20261213    gcc-13.5.0
sh           randconfig-2001-20261213    gcc-16.2.0
sh           randconfig-2002-20261213    gcc-13.5.0
sh           randconfig-2002-20261213    gcc-16.2.0
sh           randconfig-2003-20261213    gcc-13.5.0
sh           randconfig-2003-20261213    gcc-16.2.0
sh           randconfig-2004-20261213    gcc-13.5.0
sh           randconfig-2005-20261213    gcc-13.5.0
sh           randconfig-2005-20261213    gcc-16.2.0
sh           randconfig-2006-20261213    clang-24
sh           randconfig-2006-20261214    gcc-13.5.0
sh           randconfig-2007-20261213    clang-24
sh           randconfig-2007-20261214    gcc-13.5.0
sh           randconfig-2200-20261213    gcc-16.2.0 smatch
sh          randconfig-r2103-20261213    gcc-11.5.0 cocci
sh          randconfig-r2105-20261214    gcc-9.5.0  cocci
sh          randconfig-r2310-20261213    clang-22   sparse
sh          randconfig-r2311-20261213    gcc-14.4.0 sparse
sh                   se7721_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261213    clang-20
sparc        randconfig-2000-20261213    gcc-8.5.0
sparc        randconfig-2000-20261214    clang-20
sparc        randconfig-2001-20261213    clang-20
sparc        randconfig-2001-20261213    gcc-11.5.0
sparc        randconfig-2001-20261214    clang-20
sparc        randconfig-2002-20261213    gcc-14
sparc        randconfig-2002-20261213    gcc-8.5.0
sparc        randconfig-2003-20261213    gcc-14
sparc        randconfig-2003-20261213    gcc-15.3.0
sparc        randconfig-2200-20261213    gcc-15.3.0 smatch
sparc        randconfig-2200-20261214    gcc-12.5.0 smatch
sparc       randconfig-r2300-20261213    clang-23   sparse
sparc       randconfig-r2303-20261213    gcc-16.2.0 sparse
sparc       randconfig-r2304-20261213    gcc-11.5.0 sparse
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261213    clang-20
sparc64      randconfig-2000-20261214    clang-20
sparc64      randconfig-2001-20261213    clang-20
sparc64      randconfig-2001-20261213    clang-24
sparc64      randconfig-2001-20261214    clang-20
sparc64      randconfig-2002-20261213    clang-24
sparc64      randconfig-2002-20261213    gcc-14
sparc64      randconfig-2003-20261213    clang-21
sparc64      randconfig-2003-20261213    gcc-14
sparc64      randconfig-2200-20261213    gcc-10.5.0 smatch
sparc64      randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64     randconfig-r2100-20261213    gcc-8.5.0  cocci
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261213    clang-20
um           randconfig-2000-20261213    gcc-12
um           randconfig-2000-20261214    clang-20
um           randconfig-2001-20261213    clang-20
um           randconfig-2001-20261213    clang-24
um           randconfig-2001-20261214    clang-20
um           randconfig-2002-20261213    clang-18
um           randconfig-2002-20261213    gcc-14
um           randconfig-2003-20261213    gcc-14
um           randconfig-2200-20261213    clang-20   smatch
um          randconfig-r2308-20261213    clang-24   sparse
um          randconfig-r2308-20261214    gcc-16.2.0 sparse
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261213    clang-23
x86_64       randconfig-2000-20261214    gcc-14
x86_64       randconfig-2001-20261213    clang-23
x86_64       randconfig-2001-20261214    gcc-14
x86_64       randconfig-2002-20261213    clang-23
x86_64       randconfig-2002-20261214    gcc-14
x86_64       randconfig-2003-20261213    clang-23
x86_64       randconfig-2003-20261214    gcc-14
x86_64       randconfig-2004-20261213    clang-23
x86_64       randconfig-2004-20261214    gcc-14
x86_64       randconfig-2005-20261213    clang-23
x86_64       randconfig-2005-20261214    gcc-14
x86_64       randconfig-2006-20261213    clang-23
x86_64       randconfig-2006-20261213    gcc-14
x86_64       randconfig-2006-20261214    gcc-14
x86_64       randconfig-2007-20261213    gcc-14
x86_64       randconfig-2007-20261214    gcc-14
x86_64       randconfig-2008-20261213    gcc-14
x86_64       randconfig-2008-20261214    gcc-14
x86_64       randconfig-2009-20261213    clang-23
x86_64       randconfig-2009-20261213    gcc-14
x86_64       randconfig-2009-20261214    gcc-14
x86_64       randconfig-2010-20261213    clang-23
x86_64       randconfig-2010-20261213    gcc-14
x86_64       randconfig-2010-20261214    gcc-14
x86_64       randconfig-2011-20261213    gcc-14
x86_64       randconfig-2011-20261214    gcc-14
x86_64       randconfig-2100-20261213    clang-23   cocci
x86_64       randconfig-2100-20261213    gcc-14     cocci
x86_64       randconfig-2100-20261214    clang-23   cocci
x86_64       randconfig-2101-20261213    clang-23   cocci
x86_64       randconfig-2101-20261214    clang-23   cocci
x86_64       randconfig-2102-20261213    clang-23   cocci
x86_64       randconfig-2102-20261213    gcc-14     cocci
x86_64       randconfig-2102-20261214    clang-23   cocci
x86_64       randconfig-2103-20261213    clang-23   cocci
x86_64       randconfig-2103-20261214    clang-23   cocci
x86_64       randconfig-2104-20261213    clang-23   cocci
x86_64       randconfig-2104-20261214    clang-23   cocci
x86_64       randconfig-2105-20261213    clang-23   cocci
x86_64       randconfig-2105-20261213    gcc-14     cocci
x86_64       randconfig-2105-20261214    clang-23   cocci
x86_64       randconfig-2200-20261213    gcc-14     smatch
x86_64       randconfig-2200-20261214    gcc-14     smatch
x86_64       randconfig-2300-20261213    clang-23   sparse
x86_64       randconfig-2300-20261214    clang-23   sparse
x86_64       randconfig-2301-20261213    clang-23   sparse
x86_64       randconfig-2301-20261214    clang-23   sparse
x86_64       randconfig-2302-20261213    clang-23   sparse
x86_64       randconfig-2302-20261214    clang-23   sparse
x86_64      randconfig-r2110-20261213    clang-17   cocci
x86_64      randconfig-r2301-20261213    clang-23   sparse
x86_64      randconfig-r2304-20261213    clang-23   sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa       randconfig-2000-20261213    gcc-13.5.0
xtensa       randconfig-2000-20261214    gcc-14.4.0
xtensa       randconfig-2001-20261213    gcc-13.5.0
xtensa       randconfig-2001-20261214    gcc-14.4.0
xtensa       randconfig-2002-20261213    gcc-14
xtensa       randconfig-2002-20261213    gcc-15.3.0
xtensa       randconfig-2003-20261213    gcc-14
xtensa       randconfig-2003-20261213    gcc-9.5.0
xtensa       randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa      randconfig-r2102-20261214    gcc-9.5.0  cocci
xtensa      randconfig-r2103-20261214    gcc-9.5.0  cocci
xtensa      randconfig-r2104-20261213    gcc-8.5.0  cocci
xtensa      randconfig-r2109-20261213    gcc-16.2.0 cocci
xtensa      randconfig-r2308-20261213    clang-22   sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

