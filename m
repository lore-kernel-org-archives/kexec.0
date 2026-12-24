Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B425606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 12:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2khmEpqW;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=fcW2DHv+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WsGQeRfduDPNhVgwJs2FFsdJDgaymWl3Lb37oMlyuBU=; b=2khmEpqWPy8We+f/BTqOXaLxH4
	NIAOFgSiqfezJjive6OY4RhRcImI2kMYi160nCAHPHt3mgiW40R/02MN+en/j29UN+b3iaD6ipV8c
	KiUv+gDKyg2P8Q/WZWaRfXV9KFKu3bGtn2vSAJE6k5d75mVez+ERtreHxnFQHiPgV2KnNHakM6snJ
	gpQHa1lkfOwnb/HrRPXrHVX/mH3lnCfjt3jhYklux8JzrphZblwQy78Iv/xTx1HH3Ld6+NjtN8xy5
	t9127MRCBevDOt5TvimqCL5VHZXQ/n8ok3xYNtrEV+3Mrmq8GQwtK4vb8/gJMeaCl/XLpROJXqV7c
	SVbp35ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiE0-0000000F85h-3d55;
	Thu, 24 Dec 2026 12:47:16 +0000
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com ([50.112.246.219])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgiDy-0000000F84V-0ZNw;
	Thu, 24 Dec 2026 12:47:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1798116434; x=1829652434;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=WsGQeRfduDPNhVgwJs2FFsdJDgaymWl3Lb37oMlyuBU=;
  b=fcW2DHv+FPK0WAmkDEDHgSFTOEym3221tdeUDu3hGg1ndecxe4+Nj1HY
   KGNSat8HIj1lPA+Lz5XXW2hIzPy6s2k+CHJa0+ehAbaZp2JVZLZgnh89d
   lr1shYogIC+L7BeyARWQU7WxwDut0uuPvcPzZ+MREicPJeqRK/+7CUmqS
   hyIB4y7ZdtgiTrM0NV2HEjfmoe5uI854FmvmlovF2qm/VbgeFT396RhkI
   BMvT02r39mGSgqYndZtIbGDCkPKnSGMBuk/sei8vIzxa2DVXic6+rZ28/
   JSZfyC0SSTxvAIx2AJZKLZfdddrZvV4dHPmSzElGw5pMgVIyspwm2V69M
   A==;
X-CSE-ConnectionGUID: ufLudbAdQtOPA6jO8qtHoA==
X-CSE-MsgGUID: iHGswF7iRVGELo8usq8bmA==
X-IronPort-AV: E=Sophos;i="6.29,124,1794873600"; 
   d="scan'208";a="37685300"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 12:47:13 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:17385]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.17.185:2525] with esmtp (Farcaster)
 id e8965af6-5973-4ec7-8665-1c2969e4b623; Thu, 24 Dec 2026 12:47:13 +0000 (UTC)
X-Farcaster-Flow-ID: e8965af6-5973-4ec7-8665-1c2969e4b623
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 24 Dec 2026 12:47:13 +0000
Received: from dev-dsk-ddinoiu-1a-72ab907a.eu-west-1.amazon.com
 (172.19.107.143) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Thu, 24 Dec 2026
 12:47:10 +0000
From: Damian Dinoiu <ddinoiu@amazon.de>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
CC: David Woodhouse <dwmw@amazon.co.uk>, Evangelos Petrongonas
	<epetron@amazon.de>, <nh-open-source@amazon.com>,
	<liveupdate@lists.linux.dev>, <kexec@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>
Subject: [RFC PATCH 13/13] selftests/liveupdate: Add a vmtest of cooperative kexec
Date: Thu, 24 Dec 2026 12:41:32 +0000
Message-ID: <20261224124132.27270-14-ddinoiu@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224124132.27270-1-ddinoiu@amazon.de>
References: <20261224124132.27270-1-ddinoiu@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044714_257950_27E7513D 
X-CRM114-Status: GOOD (  23.39  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add luo_cpu_coop. Stage 1 preserves and unpreserves one CPU, then
preserves every secondary CPU. Stage 2 checks that the new kernel
brought them online at boot, before their files are retrieved, which
only the cooperative release does. It then finishes their session,
preserves and unpreserves one of them again, and takes each offline and
online through firmware.

vmtest.sh checks that the serial log has "cooperative kexec releases N
parked CPUs", with N one less than -smp, and no "cooperative release
taken back". It skips the test when cooperative kexec is not supported,
as under TCG. -E starts the kernels at EL2.

Signed-off-by: Damian Dinoiu <ddinoiu@amazon.de>
---
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 .../selftests/liveupdate/luo_cpu_coop.c       | 301 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |  61 +++-
 4 files changed, 359 insertions(+), 5 deletions(-)
 create mode 100644 tools/testing/selftests/liveupdate/luo_cpu_coop.c

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 0fa80f26a191a..95f881698d232 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -4,6 +4,7 @@ TEST_GEN_PROGS += liveupdate
 
 TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
 TEST_GEN_PROGS_EXTENDED += luo_cpu_preserve
+TEST_GEN_PROGS_EXTENDED += luo_cpu_coop
 TEST_GEN_PROGS_EXTENDED += luo_multi_session
 TEST_GEN_PROGS_EXTENDED += luo_stress_sessions
 TEST_GEN_PROGS_EXTENDED += luo_stress_files
diff --git a/tools/testing/selftests/liveupdate/luo_cpu_coop.c b/tools/testing/selftests/liveupdate/luo_cpu_coop.c
new file mode 100644
index 0000000000000..3a11eab1d52fe
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/luo_cpu_coop.c
@@ -0,0 +1,301 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/*
+ * A selftest of a live update in which the next kernel takes the preserved
+ * CPUs back with cooperative kexec. It needs an arm64 host with KVM: under
+ * TCG, the PSCI of QEMU reports SMCCC 1.0, the kernel refuses cooperative
+ * kexec, and vmtest.sh skips the test.
+ *
+ * Stage 1 first preserves one CPU in a session of its own and closes that
+ * session, which brings the CPU back online in the same kernel through
+ * firmware, with PSCI CPU_OFF and CPU_ON. It then preserves every secondary
+ * CPU, and fails when one of them is offline, so that stage 2 finds the same
+ * CPUs in sysfs.
+ *
+ * Stage 2 checks that the new kernel brought them online at boot and
+ * preserves none of them, before it retrieves their files. A parked CPU is
+ * online then only if the new kernel released it from its park loop. It
+ * then checks that their session finishes, that tasks run on them, that one
+ * of them can be preserved and unpreserved again, and that they can be taken
+ * offline and brought online again like any other CPU.
+ */
+
+#define _GNU_SOURCE
+#include <fcntl.h>
+#include <sched.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include <libliveupdate.h>
+
+#define TEST_SESSION_NAME "cpu-coop-session"
+#define PROBE_SESSION_NAME "cpu-coop-probe"
+#define STATE_SESSION_NAME "cpu_coop_state"
+#define STATE_MEMFD_TOKEN 999
+#define CPU_TOKEN_BASE 0x100
+
+/* As luo_cpu_preserve: CPU 0 is never preserved, and CPU 255 is the last. */
+#define MAX_CPUS 256
+
+#ifndef CPU_SET
+/* nolibc, which vmtest.sh builds against, has no cpu_set_t. */
+#define NOLIBC_CPU_BITS (8 * sizeof(unsigned long))
+
+struct nolibc_cpu_set {
+	unsigned long bits[1024 / NOLIBC_CPU_BITS];
+};
+
+#define cpu_set_t struct nolibc_cpu_set
+
+static void nolibc_cpu_set(int cpu, cpu_set_t *set)
+{
+	set->bits[cpu / NOLIBC_CPU_BITS] |= 1UL << (cpu % NOLIBC_CPU_BITS);
+}
+
+#define CPU_ZERO(set) memset(set, 0, sizeof(cpu_set_t))
+#define CPU_SET(cpu, set) nolibc_cpu_set(cpu, set)
+#endif
+
+static int read_cpu_attr(int cpu, const char *attr)
+{
+	char path[64], buf[16] = {};
+	int fd, len;
+
+	snprintf(path, sizeof(path), "/sys/devices/system/cpu/cpu%d/%s",
+		 cpu, attr);
+	fd = open(path, O_RDONLY);
+	if (fd < 0)
+		return -1;
+	len = read(fd, buf, sizeof(buf) - 1);
+	close(fd);
+
+	return len > 0 ? atoi(buf) : -1;
+}
+
+static int write_cpu_online(int cpu, int online)
+{
+	char path[64];
+	int fd, len;
+
+	snprintf(path, sizeof(path), "/sys/devices/system/cpu/cpu%d/online",
+		 cpu);
+	fd = open(path, O_WRONLY);
+	if (fd < 0)
+		return -1;
+	len = write(fd, online ? "1" : "0", 1);
+	close(fd);
+
+	return len == 1 ? 0 : -1;
+}
+
+/*
+ * The first CPU after @cpu that can be preserved, so with a preserve
+ * attribute, or -1.
+ */
+static int next_test_cpu(int cpu)
+{
+	for (cpu++; cpu < MAX_CPUS; cpu++) {
+		if (read_cpu_attr(cpu, "preserve") >= 0)
+			return cpu;
+	}
+
+	return -1;
+}
+
+static int preserve_cpu(int session_fd, int cpu)
+{
+	char path[64];
+	int cpu_fd, ret;
+
+	snprintf(path, sizeof(path), "/sys/devices/system/cpu/cpu%d/preserve",
+		 cpu);
+	cpu_fd = open(path, O_RDONLY);
+	if (cpu_fd < 0)
+		return -1;
+
+	ret = luo_session_preserve_fd(session_fd, cpu_fd, CPU_TOKEN_BASE + cpu);
+	close(cpu_fd);
+
+	return ret;
+}
+
+/* Move this task to @cpu and check that it runs there. */
+static int run_on_cpu(int cpu)
+{
+	unsigned int cur;
+	cpu_set_t set;
+
+	CPU_ZERO(&set);
+	CPU_SET(cpu, &set);
+	if (syscall(__NR_sched_setaffinity, 0, sizeof(set), &set))
+		return -1;
+	if (syscall(__NR_getcpu, &cur, NULL, NULL))
+		return -1;
+
+	return cur == (unsigned int)cpu ? 0 : -1;
+}
+
+static void run_anywhere(void)
+{
+	cpu_set_t set;
+
+	memset(&set, 0xff, sizeof(set));
+	if (syscall(__NR_sched_setaffinity, 0, sizeof(set), &set))
+		fail_exit("Cannot reset the CPU affinity");
+}
+
+/*
+ * Preserve @cpu in a session of its own and close the session, which
+ * unpreserves it and starts it again through firmware. The CPU must be
+ * online and not preserved afterwards.
+ */
+static void unpreserve_round_trip(int luo_fd, int cpu, int stage)
+{
+	int session_fd;
+
+	session_fd = luo_create_session(luo_fd, PROBE_SESSION_NAME);
+	if (session_fd < 0)
+		fail_exit("luo_create_session for '%s'", PROBE_SESSION_NAME);
+	if (preserve_cpu(session_fd, cpu) < 0)
+		fail_exit("preserve_cpu for cpu %d", cpu);
+	if (read_cpu_attr(cpu, "online") != 0)
+		fail_exit("CPU %d is still online after preservation", cpu);
+	close(session_fd);
+
+	if (read_cpu_attr(cpu, "online") != 1)
+		fail_exit("CPU %d is not online after its session was closed", cpu);
+	if (read_cpu_attr(cpu, "preserve") != 0)
+		fail_exit("CPU %d still reads as preserved after its session was closed",
+			  cpu);
+	if (run_on_cpu(cpu) < 0)
+		fail_exit("Cannot run on CPU %d after its session was closed", cpu);
+	run_anywhere();
+
+	ksft_print_msg("[STAGE %d] CPU %d preserved and unpreserved\n", stage,
+		       cpu);
+}
+
+/* Stage 1: Executed before kexec */
+static void run_stage_1(int luo_fd)
+{
+	int cpu, session_fd, first = -1, nr = 0;
+
+	for (cpu = next_test_cpu(0); cpu > 0; cpu = next_test_cpu(cpu)) {
+		if (read_cpu_attr(cpu, "preserve") != 0 ||
+		    read_cpu_attr(cpu, "online") != 1)
+			fail_exit("CPU %d is not online, or already preserved",
+				  cpu);
+		if (first < 0)
+			first = cpu;
+	}
+	if (first < 0)
+		fail_exit("No online CPU with a preserve attribute found");
+
+	unpreserve_round_trip(luo_fd, first, 1);
+
+	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
+
+	session_fd = luo_create_session(luo_fd, TEST_SESSION_NAME);
+	if (session_fd < 0)
+		fail_exit("luo_create_session for '%s'", TEST_SESSION_NAME);
+
+	for (cpu = next_test_cpu(0); cpu > 0; cpu = next_test_cpu(cpu)) {
+		if (preserve_cpu(session_fd, cpu) < 0)
+			fail_exit("preserve_cpu for cpu %d", cpu);
+		if (read_cpu_attr(cpu, "online") != 0)
+			fail_exit("CPU %d is still online after preservation", cpu);
+		if (read_cpu_attr(cpu, "preserve") != 1)
+			fail_exit("CPU %d does not read as preserved", cpu);
+		nr++;
+	}
+
+	ksft_print_msg("[STAGE 1] %d CPUs preserved and offline\n", nr);
+
+	close(luo_fd);
+	daemonize_and_wait();
+}
+
+/* Stage 2: Executed after kexec */
+static void run_stage_2(int luo_fd, int state_session_fd)
+{
+	int stage, cpu, session_fd, fd, first = -1, nr = 0;
+
+	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
+	if (stage != 2)
+		fail_exit("State memfd reads stage %d", stage);
+
+	/* Before any retrieval, the new kernel took the CPUs back at boot. */
+	for (cpu = next_test_cpu(0); cpu > 0; cpu = next_test_cpu(cpu)) {
+		if (read_cpu_attr(cpu, "online") != 1)
+			fail_exit("CPU %d is not online after kexec", cpu);
+		if (read_cpu_attr(cpu, "preserve") != 0)
+			fail_exit("CPU %d still reads as preserved", cpu);
+		if (run_on_cpu(cpu) < 0)
+			fail_exit("Cannot run on CPU %d", cpu);
+		if (first < 0)
+			first = cpu;
+		nr++;
+	}
+	if (!nr)
+		fail_exit("No CPU with a preserve attribute found");
+	run_anywhere();
+
+	ksft_print_msg("[STAGE 2] %d CPUs online and running tasks\n", nr);
+
+	session_fd = luo_retrieve_session(luo_fd, TEST_SESSION_NAME);
+	if (session_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'", TEST_SESSION_NAME);
+
+	for (cpu = next_test_cpu(0); cpu > 0; cpu = next_test_cpu(cpu)) {
+		fd = luo_session_retrieve_fd(session_fd, CPU_TOKEN_BASE + cpu);
+		if (fd < 0)
+			fail_exit("luo_session_retrieve_fd for cpu %d", cpu);
+		close(fd);
+	}
+
+	if (luo_session_finish(session_fd) < 0)
+		fail_exit("luo_session_finish for test session");
+	close(session_fd);
+
+	for (cpu = next_test_cpu(0); cpu > 0; cpu = next_test_cpu(cpu)) {
+		if (read_cpu_attr(cpu, "online") != 1 ||
+		    read_cpu_attr(cpu, "preserve") != 0)
+			fail_exit("CPU %d is not back after its session finished",
+				  cpu);
+		if (run_on_cpu(cpu) < 0)
+			fail_exit("Cannot run on CPU %d", cpu);
+	}
+	run_anywhere();
+
+	/*
+	 * A second hop through the park loop, by a CPU that entered this
+	 * kernel through the cooperative page.
+	 */
+	unpreserve_round_trip(luo_fd, first, 2);
+
+	/* Firmware turns these CPUs off and on like any other CPU. */
+	for (cpu = next_test_cpu(0); cpu > 0; cpu = next_test_cpu(cpu)) {
+		if (write_cpu_online(cpu, 0) < 0 || read_cpu_attr(cpu, "online") != 0)
+			fail_exit("Cannot take CPU %d offline", cpu);
+		if (write_cpu_online(cpu, 1) < 0 || read_cpu_attr(cpu, "online") != 1)
+			fail_exit("Cannot bring CPU %d back online", cpu);
+	}
+
+	ksft_print_msg("[STAGE 2] %d CPUs went offline and online again\n", nr);
+
+	if (luo_session_finish(state_session_fd) < 0)
+		fail_exit("luo_session_finish for state session");
+	close(state_session_fd);
+
+	ksft_print_msg("\n--- CPU COOPERATIVE KEXEC TEST PASSED ---\n");
+}
+
+int main(int argc, char *argv[])
+{
+	return luo_test(argc, argv, STATE_SESSION_NAME,
+			run_stage_1, run_stage_2);
+}
diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index b30e24f853b24..ec2d16eaf2e83 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -21,6 +21,7 @@ TEST_NAMES=(
 	"luo_stress_files"
 	"luo_stress_sessions"
 	"luo_cpu_preserve"
+	"luo_cpu_coop"
 )
 
 function usage() {
diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 5ce4a78280343..262ae2fe71393 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -11,6 +11,8 @@ kernel_dir=$(realpath "$test_dir/../../../..")
 workspace_dir=""
 headers_dir=""
 initrd=""
+nr_cpus=4
+qemu_timeout=30s
 KEEP_WORKSPACE=0
 
 source "$test_dir/../kselftest/ktap_helpers.sh"
@@ -37,13 +39,15 @@ function get_arch_conf() {
 
 function usage() {
 	cat <<EOF
-$0 [-d build_dir] [-j jobs] [-t target_arch] [-T test_name] [-w workspace_dir] [-k] [-h]
+$0 [-d build_dir] [-j jobs] [-t target_arch] [-T test_name] [-w workspace_dir]
+	[-E] [-k] [-h]
 Options:
 	-d)	path to the kernel build directory (default: .luo_test_build.<arch>)
 	-j)	number of jobs for compilation
 	-t)	run test for target_arch (aarch64, x86_64, riscv64)
 	-T)	test name to run (default: luo_kexec_simple)
 	-w)	custom workspace directory (default: creates temp dir)
+	-E)	start the kernels at EL2 (aarch64 only, QEMU virtualization=on)
 	-k)	keep workspace directory
 	-h)	display this help
 EOF
@@ -176,24 +180,64 @@ EOF
 	"$build_dir/scripts/gen_init_cpio" "$workspace_dir/cpio_list" > "$initrd"
 }
 
+# Some results are visible only in the kernel log, which the serial console
+# holds for both kernels. skip_on_kernel_log() skips when the kernel that
+# preserved the CPUs cannot use cooperative kexec: EL2 without VHE, or no PSCI
+# CPU_OFF and AFFINITY_INFO through SMCCC 1.1. It runs before the check for
+# "TEST PASSED": without cooperative kexec the new kernel keeps the preserved
+# CPUs offline, so stage 2 fails. check_kernel_log() runs after it, and checks
+# that the new kernel released every secondary CPU and took no release back.
+function skip_on_kernel_log() {
+	local test_name=$1
+	local serial=$2
+
+	case "$test_name" in
+	luo_cpu_coop)
+		if grep -q "cooperative kexec is not supported here" "$serial"; then
+			skip "cooperative kexec is not supported in this VM"
+		fi
+		;;
+	esac
+}
+
+function check_kernel_log() {
+	local test_name=$1
+	local serial=$2
+	local nr_secondary=$((nr_cpus - 1))
+
+	case "$test_name" in
+	luo_cpu_coop)
+		if ! grep -q "cooperative kexec releases $nr_secondary parked CPUs" "$serial"; then
+			fail "The new kernel did not release $nr_secondary CPUs"
+		fi
+		if grep -q "cooperative release taken back" "$serial"; then
+			fail "The new kernel took a release back"
+		fi
+		;;
+	esac
+}
+
 function run_qemu() {
 	local qemu_cmd=$1
 	local cmdline=$2
 	local kernel_path=$3
+	local test_name=$4
 	local serial="$workspace_dir/qemu.serial"
 
 	cmdline="$cmdline liveupdate=on panic=-1"
 
 	echo "# Serial Log: $serial"
-	timeout 30s \
-	$qemu_cmd -m 1G -smp 4 -no-reboot -nographic -nodefaults \
+	timeout "$qemu_timeout" \
+	$qemu_cmd -m 1G -smp "$nr_cpus" -no-reboot -nographic -nodefaults \
 		  -accel kvm -accel hvf -accel tcg \
 		  -serial file:"$serial" \
 		  -append "$cmdline" \
 		  -kernel "$kernel_path" \
 		  -initrd "$initrd"
 
+	skip_on_kernel_log "$test_name" "$serial"
 	grep "TEST PASSED" "$serial" &> /dev/null || fail "Liveupdate failed"
+	check_kernel_log "$test_name" "$serial"
 }
 
 function target_to_arch() {
@@ -212,17 +256,19 @@ function main() {
 	local target="$(uname -m)"
 	local test_name="luo_kexec_simple"
 	local workspace_arg=""
+	local el2=0
 
 	set -o errtrace
 	trap fail ERR
 
-	while getopts 'hd:j:t:T:w:k' opt; do
+	while getopts 'hd:j:t:T:w:Ek' opt; do
 		case $opt in
 		d) build_dir="$OPTARG" ;;
 		j) jobs="$OPTARG" ;;
 		t) target="$OPTARG" ;;
 		T) test_name="$OPTARG" ;;
 		w) workspace_arg="$OPTARG" ;;
+		E) el2=1 ;;
 		k) KEEP_WORKSPACE=1 ;;
 		h) usage; exit 0 ;;
 		*) echo "Unknown argument $opt"; usage; exit 1 ;;
@@ -255,6 +301,11 @@ function main() {
 	mkdir -p "$build_dir"
 	build_dir=$(realpath "$build_dir")
 	get_arch_conf "$arch"
+	if [ "$el2" -eq 1 ]; then
+		[[ "$arch" == "arm64" ]] || skip "-E needs aarch64"
+		QEMU_CMD="${QEMU_CMD/-M virt/-M virt,virtualization=on,its=off}"
+		qemu_timeout=180s
+	fi
 
 	local make_cmd="make -s ARCH=$arch CROSS_COMPILE=$CROSS_COMPILE -j$jobs"
 	local make_cmd_build="$make_cmd -C $kernel_dir O=$build_dir"
@@ -264,7 +315,7 @@ function main() {
 	local final_kernel="$build_dir/arch/$arch/boot/$KERNEL_IMAGE"
 	mkinitrd "$build_dir" "$final_kernel" "$test_name"
 
-	run_qemu "$QEMU_CMD" "$KERNEL_CMDLINE" "$final_kernel"
+	run_qemu "$QEMU_CMD" "$KERNEL_CMDLINE" "$final_kernel" "$test_name"
 	ktap_test_pass "$test_name succeeded"
 }
 
-- 
2.47.3


